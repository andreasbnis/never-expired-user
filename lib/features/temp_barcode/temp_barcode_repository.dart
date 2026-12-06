import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../core/observers/logger.dart';

class TempBarcode {
  final String code;
  final Timestamp? created;

  /// Nama produk yang sudah memakai kode ini (data master atau pengajuan).
  final String? usedBy;

  const TempBarcode({required this.code, this.created, this.usedBy});
}

/// Barcode sementara untuk produk UMKM yang belum punya barcode resmi.
///
/// Format EAN-13: 2 + ID UMKM (5 digit) + nomor urut (6 digit) + digit kontrol.
/// Awalan 2 adalah rentang GS1 untuk peredaran terbatas, jadi tidak bentrok
/// dengan barcode resmi.
class TempBarcodeRepository {
  final FirebaseFirestore firebaseFirestore;
  final FirebaseAuth firebaseAuth;

  const TempBarcodeRepository({
    required this.firebaseFirestore,
    required this.firebaseAuth,
  });

  DocumentReference<Map<String, dynamic>> get _userDocument {
    return firebaseFirestore
        .collection('users')
        .doc(firebaseAuth.currentUser?.uid);
  }

  CollectionReference<Map<String, dynamic>> get _collection {
    return _userDocument.collection('temp_barcodes');
  }

  /// Digit kontrol EAN-13 dari 12 digit pertama.
  static int checkDigit(String twelveDigits) {
    var sum = 0;
    for (var i = 0; i < 12; i++) {
      final digit = int.parse(twelveDigits[i]);
      sum += i.isOdd ? digit * 3 : digit;
    }
    return (10 - (sum % 10)) % 10;
  }

  static String build({required int umkmId, required int sequence}) {
    final body = '2${umkmId.toString().padLeft(5, '0')}'
        '${sequence.toString().padLeft(6, '0')}';
    return '$body${checkDigit(body)}';
  }

  static int _toInt(dynamic value) {
    if (value is num) return value.toInt();
    return int.tryParse('$value') ?? 0;
  }

  Future<List<TempBarcode>> getAll() async {
    try {
      final snapshot =
          await _collection.orderBy('created', descending: true).get();
      final result = <TempBarcode>[];
      for (final doc in snapshot.docs) {
        final data = doc.data();
        final code = (data['code'] ?? doc.id) as String;
        result.add(TempBarcode(
          code: code,
          created: data['created'] is Timestamp ? data['created'] : null,
          usedBy: await findProductName(code),
        ));
      }
      return result;
    } catch (error) {
      Logger.error('TempBarcodeRepository getAll error $error');
      rethrow;
    }
  }

  /// Nama produk yang sudah memakai [code], atau null bila belum dipakai.
  /// Dicek di data master dan di pengajuan milik user sendiri.
  Future<String?> findProductName(String code) async {
    try {
      final global = await firebaseFirestore
          .collection('global_products')
          .where('barcode', isEqualTo: code)
          .limit(1)
          .get();
      if (global.docs.isNotEmpty) {
        return '${global.docs.first.data()['name'] ?? code}';
      }
      final submitted = await firebaseFirestore
          .collection('new_products')
          .where('creator_id', isEqualTo: firebaseAuth.currentUser?.uid)
          .where('barcode', isEqualTo: code)
          .limit(1)
          .get();
      for (final doc in submitted.docs) {
        if (doc.data()['submit_status'] != 'rejected') {
          return '${doc.data()['name'] ?? code}';
        }
      }
    } catch (error) {
      Logger.error('findProductName error $error');
    }
    return null;
  }

  /// Buat barcode baru. ID UMKM diberikan sekali per akun dari penghitung
  /// global, lalu nomor urut bertambah per akun.
  Future<String> create() async {
    try {
      final counterRef = firebaseFirestore.collection('counters').doc('umkm');

      final code = await firebaseFirestore.runTransaction((transaction) async {
        final userSnapshot = await transaction.get(_userDocument);
        final userData = userSnapshot.data() ?? {};

        var umkmId = _toInt(userData['umkm_id']);
        DocumentSnapshot<Map<String, dynamic>>? counterSnapshot;
        if (umkmId <= 0) {
          counterSnapshot = await transaction.get(counterRef);
        }

        // semua baca selesai, baru tulis
        if (umkmId <= 0) {
          final next = _toInt(counterSnapshot?.data()?['next']);
          if (counterSnapshot?.exists == true && next > 0) {
            umkmId = next;
            transaction.update(counterRef, {'next': next + 1});
          } else {
            umkmId = 1;
            transaction.set(counterRef, {'next': 2});
          }
        }

        final sequence = _toInt(userData['temp_barcode_counter']) + 1;
        final code = build(umkmId: umkmId, sequence: sequence);

        transaction.update(_userDocument, {
          'umkm_id': umkmId,
          'temp_barcode_counter': sequence,
        });
        transaction.set(_collection.doc(code), {
          'code': code,
          'created': FieldValue.serverTimestamp(),
        });

        return code;
      });

      return code;
    } catch (error) {
      Logger.error('TempBarcodeRepository create error $error');
      rethrow;
    }
  }
}
