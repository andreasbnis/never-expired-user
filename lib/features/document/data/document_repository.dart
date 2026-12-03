import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../core/observers/logger.dart';
import 'document_model.dart';

/// Simpan & baca dokumen user di Firestore.
class DocumentRepository {
  final FirebaseFirestore firebaseFirestore;
  final FirebaseAuth firebaseAuth;

  const DocumentRepository({
    required this.firebaseFirestore,
    required this.firebaseAuth,
  });

  CollectionReference<Map<String, dynamic>> get _collection {
    return firebaseFirestore
        .collection('users')
        .doc(firebaseAuth.currentUser?.uid)
        .collection('documents');
  }

  /// Semua dokumen, urut dari masa berlaku paling awal.
  Future<List<DocumentModel>> getAll() async {
    try {
      final snapshot = await _collection.get();
      final documents = snapshot.docs.map((doc) {
        return DocumentModel.fromJson(doc.data(), id: doc.id);
      }).toList();
      documents.sort((a, b) {
        final x = a.expiryDate;
        final y = b.expiryDate;
        if (x == null && y == null) return 0;
        if (x == null) return 1;
        if (y == null) return -1;
        return x.compareTo(y);
      });
      return documents;
    } catch (error) {
      Logger.error('DocumentRepository getAll error $error');
      rethrow;
    }
  }

  Future<void> save(DocumentModel document) async {
    try {
      if (document.id == null) {
        await _collection.add({
          ...document.toJson(),
          'created': FieldValue.serverTimestamp(),
        });
      } else {
        await _collection.doc(document.id).update(document.toJson());
      }
    } catch (error) {
      Logger.error('DocumentRepository save error $error');
      rethrow;
    }
  }

  Future<void> delete(String id) async {
    try {
      await _collection.doc(id).delete();
    } catch (error) {
      Logger.error('DocumentRepository delete error $error');
      rethrow;
    }
  }
}
