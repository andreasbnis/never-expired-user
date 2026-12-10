import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';

import '../../../../core/observers/logger.dart';
import '../../../../core/utils/image_compress_info.dart';
import '../../../../shared/extensions/product_sort_parsing.dart';
import '../../../../core/space/space_service.dart';
import '../../../../service_locator.dart';
import '../models/dashboard_summary.dart';
import '../models/location_model.dart';
import '../models/product_model.dart';
import '../models/stock_allocation.dart';

abstract class ProductRemoteDataSource {
  Future<List<ProductModel>> getMyProducts({
    required int limit,
    String? startFromId,
    String? barcode,
    String? name,
    String? categoryId,
    String? locationId,
    ProductSort? sort,
  });
  Future<void> updateMyProductQuantity({
    required ProductModel product,
    required int newQuantity,
    StockReason? reason,
  });
  Future<void> deleteMyProduct({
    required ProductModel product,
  });
  Future<List<ProductModel>> getActiveBatches({
    required String barcode,
  });
  Future<void> stockOut({
    required List<StockAllocation> allocations,
    required StockReason reason,
  });
  Future<DashboardSummary> getDashboard();
  Future<void> confirmFinal({
    required String batchId,
    required String answer,
    AppSpace space = AppSpace.pribadi,
  });
  Future<Map<AppSpace, List<ProductModel>>> getActiveBatchesAllSpaces();
  Future<List<StockMovementModel>> getMovements({int days = 90});
  Future<int> moveLocation({
    List<String>? batchIds,
    String? fromLocationId,
    required LocationModel to,
  });
  Future<List<ProductModel>> getGlobalProducts({
    required int limit,
    String? startFromId,
    String? barcode,
  });
  Future<void> addProduct({
    required ProductModel product,
  });
  Future<void> submitNewProduct({
    required ProductModel product,
    required File? frontImage,
    required File? backImage,
    Map<String, dynamic> extra = const {},
  });
  Future<List<ProductModel>> getSubmittedNewProducts({
    required int limit,
    String? startFromId,
    String? status,
  });
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  final FirebaseAuth firebaseAuth;
  final FirebaseFirestore firebaseFirestore;
  final FirebaseStorage firebaseStorage;
  final ImageCompressInfo imageCompressInfo;

  ProductRemoteDataSourceImpl({
    required this.firebaseAuth,
    required this.firebaseFirestore,
    required this.firebaseStorage,
    required this.imageCompressInfo,
  });

  // Nama koleksi tergantung ruang aktif (Pribadi / UMKM).
  AppSpace get _space => sl<SpaceService>().current.value;
  String get _batchesName => '${_space.collectionPrefix}products';
  String get _archivedName => '${_space.collectionPrefix}archived_products';
  String get _movementsName => '${_space.collectionPrefix}stock_movements';

  CollectionReference<Map<String, dynamic>> _batchesOf(AppSpace space) {
    return _userDocument.collection('${space.collectionPrefix}products');
  }

  DocumentReference<Map<String, dynamic>> get _userDocument {
    return firebaseFirestore
        .collection('users')
        .doc(firebaseAuth.currentUser?.uid);
  }

  CollectionReference<Map<String, dynamic>> get _batchesCollection {
    return _userDocument.collection(_batchesName);
  }

  /// Kode batch berurutan per user, misal B-001.
  static String formatBatchCode(int number) {
    return 'B-${number.toString().padLeft(3, '0')}';
  }

  static int _toInt(dynamic value) {
    if (value is num) {
      return value.toInt();
    }
    return int.tryParse('$value') ?? 0;
  }

  static double _toDouble(dynamic value) {
    if (value is num) {
      return value.toDouble();
    }
    return double.tryParse('$value') ?? 0;
  }

  static bool _isSameDay(Timestamp a, Timestamp b) {
    final x = a.toDate();
    final y = b.toDate();
    return x.year == y.year && x.month == y.month && x.day == y.day;
  }

  /// Catat satu pergerakan stok (masuk/keluar/penyesuaian) di dalam transaksi.
  void _addMovement({
    required Transaction transaction,
    required String batchId,
    required Map<String, dynamic> batchData,
    required String type,
    required double quantity,
    String? reason,
    AppSpace? space,
  }) {
    final name = space == null
        ? _movementsName
        : '${space.collectionPrefix}stock_movements';
    transaction.set(
      _userDocument.collection(name).doc(),
      {
        'batch_id': batchId,
        'batch_code': batchData['batch_code'],
        'product_id': batchData['product_id'],
        'barcode': batchData['barcode'],
        'name': batchData['name'],
        'type': type,
        'quantity': quantity,
        'reason': reason,
        'created': FieldValue.serverTimestamp(),
      },
    );
  }

  /// Batch yang habis dipindah ke arsip (tidak dihapus permanen).
  void _archiveBatch({
    required Transaction transaction,
    required DocumentReference<Map<String, dynamic>> batchRef,
    required Map<String, dynamic> batchData,
    AppSpace? space,
  }) {
    final name = space == null
        ? _archivedName
        : '${space.collectionPrefix}archived_products';
    transaction.set(
      _userDocument.collection(name).doc(batchRef.id),
      {
        ...batchData,
        'quantity': 0.0,
        'status': 'arsip',
        'archived_at': FieldValue.serverTimestamp(),
        'updated': FieldValue.serverTimestamp(),
      },
    );
    transaction.delete(batchRef);
  }

  /// Beri kode batch ke data lama (dibuat sebelum fitur batch ada).
  Future<List<ProductModel>> _ensureBatchCodes(
    List<ProductModel> products,
  ) async {
    final missing = products.where((product) {
      return product.batchCode == null && product.id != null;
    }).toList();
    if (missing.isEmpty) {
      return products;
    }

    try {
      final codes = <String, String>{};
      await firebaseFirestore.runTransaction((transaction) async {
        codes.clear();
        final userSnapshot = await transaction.get(_userDocument);
        var counter = _toInt(userSnapshot.data()?['batch_counter']);

        for (final product in missing) {
          counter++;
          final code = formatBatchCode(counter);
          codes[product.id!] = code;
          transaction.update(_batchesCollection.doc(product.id), {
            'batch_code': code,
            if (product.initialQuantity == null)
              'initial_quantity': product.quantity ?? 0.0,
          });
        }
        transaction.update(_userDocument, {'batch_counter': counter});
      });

      return products.map((product) {
        final code = codes[product.id];
        if (code == null) {
          return product;
        }
        return product.copyWith(
          batchCode: code,
          initialQuantity: product.initialQuantity ?? product.quantity,
        );
      }).toList();
    } catch (error) {
      Logger.error('_ensureBatchCodes error $error');

      return products;
    }
  }

  @override
  Future<List<ProductModel>> getMyProducts({
    required int limit,
    String? startFromId,
    String? barcode,
    String? name,
    String? categoryId,
    String? locationId,
    ProductSort? sort,
  }) async {
    try {
      Logger.info(
          'getMyProducts params: limit $limit, startFromId $startFromId, barcode $barcode, name $name, categoryId $categoryId, locationId $locationId, sort $sort');

      final userProductsCollection = _batchesCollection;

      // QUERY START
      Query<Map<String, dynamic>> query;

      // add limit
      query = userProductsCollection.limit(limit);

      // if startFromId is not null, start after the document
      if (startFromId != null) {
        final startFromDocument =
            await userProductsCollection.doc(startFromId).get();
        Logger.success('getMyProducts startFromDocument $startFromDocument');

        query = query.startAfterDocument(startFromDocument);
      }

      // if barcode is not null, filter by barcode
      if (barcode != null) {
        query = query.where('barcode', isEqualTo: barcode);
      }

      // if name is not null, filter by name
      if (name != null) {
        // add start name filter
        query = query.where('name', isGreaterThanOrEqualTo: name);
      }

      // if categoryId is not null, filter by categoryId
      if (categoryId != null) {
        query = query.where('category.id', isEqualTo: categoryId);
      }

      // if locationId is not null, filter by locationId
      if (locationId != null) {
        query = query.where('location.id', isEqualTo: locationId);
      }

      // sort
      if (sort != null) {
        switch (sort) {
          case ProductSort.nameAsc:
            query = query.orderBy('name');
            break;
          case ProductSort.nameDesc:
            query = query.orderBy('name', descending: true);
            break;
          case ProductSort.quantityAsc:
            query = query.orderBy('quantity');
            break;
          case ProductSort.quantityDesc:
            query = query.orderBy('quantity', descending: true);
            break;
          case ProductSort.latestUpdated:
            query = query.orderBy('updated', descending: true);
            break;
          case ProductSort.expiryDateAsc:
            query = query.orderBy('expiry_date');
            break;
          case ProductSort.expiryDateDesc:
            query = query.orderBy('expiry_date', descending: true);
            break;
        }
      }

      Logger.info('getMyProducts query $query');
      // QUERY END

      // get products
      final products = await query.get();
      Logger.success('getMyProducts products $products');

      return await _ensureBatchCodes(products.docs.map((doc) {
        return ProductModel.fromJson(
          doc.data(),
          id: doc.id,
        );
      }).toList());
    } catch (error) {
      Logger.error('getMyProducts error $error');

      rethrow;
    }
  }

  @override
  Future<void> updateMyProductQuantity({
    required ProductModel product,
    required int newQuantity,
    StockReason? reason,
  }) async {
    try {
      Logger.info(
          'updateMyProductQuantity params: product $product, newQuantity $newQuantity, reason $reason');

      final batchRef = _batchesCollection.doc(product.id);

      await firebaseFirestore.runTransaction((transaction) async {
        final snapshot = await transaction.get(batchRef);
        final data = snapshot.data();
        if (data == null) {
          throw Exception('Batch not found');
        }

        final oldQuantity = _toDouble(data['quantity']);
        final delta = newQuantity.toDouble() - oldQuantity;

        if (delta > 0) {
          _addMovement(
            transaction: transaction,
            batchId: batchRef.id,
            batchData: data,
            type: 'masuk',
            quantity: delta,
            reason: 'tambah_manual',
          );
        } else if (delta < 0) {
          final stockReason = reason ?? StockReason.used;
          _addMovement(
            transaction: transaction,
            batchId: batchRef.id,
            batchData: data,
            type: stockReason.movementType,
            quantity: -delta,
            reason: stockReason.value,
          );
        }

        if (newQuantity <= 0) {
          _archiveBatch(
            transaction: transaction,
            batchRef: batchRef,
            batchData: data,
          );
        } else {
          transaction.update(batchRef, {
            'quantity': newQuantity.toDouble(),
            if (delta > 0)
              'initial_quantity': _toDouble(
                    data['initial_quantity'] ?? oldQuantity,
                  ) +
                  delta,
            'updated': FieldValue.serverTimestamp(),
          });
        }
      });

      Logger.success('updateMyProductQuantity');
    } catch (error) {
      Logger.error('updateMyProductQuantity error $error');

      rethrow;
    }
  }

  @override
  Future<void> deleteMyProduct({
    required ProductModel product,
  }) async {
    try {
      Logger.info('deleteMyProduct params: product $product');

      final batchRef = _batchesCollection.doc(product.id);

      // batch tidak dihapus permanen, tetapi dipindah ke arsip
      await firebaseFirestore.runTransaction((transaction) async {
        final snapshot = await transaction.get(batchRef);
        final data = snapshot.data();
        if (data == null) {
          return;
        }

        final quantity = _toDouble(data['quantity']);
        if (quantity > 0) {
          _addMovement(
            transaction: transaction,
            batchId: batchRef.id,
            batchData: data,
            type: 'penyesuaian',
            quantity: quantity,
            reason: 'hapus',
          );
        }
        _archiveBatch(
          transaction: transaction,
          batchRef: batchRef,
          batchData: data,
        );
      });

      Logger.success('deleteMyProduct');
    } catch (error) {
      Logger.error('deleteMyProduct error $error');

      rethrow;
    }
  }

  @override
  Future<List<ProductModel>> getActiveBatches({
    required String barcode,
  }) async {
    try {
      Logger.info('getActiveBatches params: barcode $barcode');

      final snapshot =
          await _batchesCollection.where('barcode', isEqualTo: barcode).get();

      final batches = await _ensureBatchCodes(snapshot.docs.map((doc) {
        return ProductModel.fromJson(doc.data(), id: doc.id);
      }).where((batch) {
        return (batch.quantity ?? 0) > 0;
      }).toList());

      // urutkan FEFO: kedaluwarsa paling awal di atas
      batches.sort((a, b) {
        final x = a.expiryDate;
        final y = b.expiryDate;
        if (x == null && y == null) return 0;
        if (x == null) return 1;
        if (y == null) return -1;
        return x.compareTo(y);
      });

      Logger.success('getActiveBatches ${batches.length}');

      return batches;
    } catch (error) {
      Logger.error('getActiveBatches error $error');

      rethrow;
    }
  }

  @override
  Future<void> stockOut({
    required List<StockAllocation> allocations,
    required StockReason reason,
  }) async {
    try {
      Logger.info(
          'stockOut params: ${allocations.length} batches, reason $reason');

      final takes = allocations.where((allocation) {
        return allocation.quantity > 0 && allocation.batch.id != null;
      }).toList();
      if (takes.isEmpty) {
        return;
      }

      await firebaseFirestore.runTransaction((transaction) async {
        // baca semua batch dulu (aturan transaksi Firestore)
        final snapshots =
            <DocumentSnapshot<Map<String, dynamic>>>[];
        for (final take in takes) {
          snapshots.add(
            await transaction.get(_batchesCollection.doc(take.batch.id)),
          );
        }

        for (var i = 0; i < takes.length; i++) {
          final snapshot = snapshots[i];
          final data = snapshot.data();
          if (data == null) {
            throw Exception('Batch not found');
          }

          final available = _toDouble(data['quantity']);
          final quantity = takes[i].quantity;
          if (quantity > available) {
            throw Exception('Quantity exceeds batch stock');
          }

          _addMovement(
            transaction: transaction,
            batchId: snapshot.id,
            batchData: data,
            type: reason.movementType,
            quantity: quantity,
            reason: reason.value,
          );

          final rest = available - quantity;
          if (rest <= 0) {
            _archiveBatch(
              transaction: transaction,
              batchRef: snapshot.reference,
              batchData: data,
            );
          } else {
            transaction.update(snapshot.reference, {
              'quantity': rest,
              'updated': FieldValue.serverTimestamp(),
            });
          }
        }
      });

      Logger.success('stockOut');
    } catch (error) {
      Logger.error('stockOut error $error');

      rethrow;
    }
  }

  @override
  Future<DashboardSummary> getDashboard() async {
    try {
      Logger.info('getDashboard');

      final snapshot = await _batchesCollection.get();
      final batches = await _ensureBatchCodes(snapshot.docs.map((doc) {
        return ProductModel.fromJson(doc.data(), id: doc.id);
      }).where((batch) {
        return (batch.quantity ?? 0) > 0;
      }).toList());

      batches.sort((a, b) {
        final x = a.expiryDate;
        final y = b.expiryDate;
        if (x == null && y == null) return 0;
        if (x == null) return 1;
        if (y == null) return -1;
        return x.compareTo(y);
      });

      // aktivitas 3 hari terakhir
      List<StockMovementModel> movements = [];
      try {
        final since = Timestamp.fromDate(
          DateTime.now().subtract(const Duration(days: 3)),
        );
        final movementSnapshot = await _userDocument
            .collection(_movementsName)
            .where('created', isGreaterThanOrEqualTo: since)
            .orderBy('created', descending: true)
            .limit(5)
            .get();
        movements = movementSnapshot.docs.map((doc) {
          return StockMovementModel.fromJson(doc.data(), id: doc.id);
        }).toList();
      } catch (error) {
        Logger.error('getDashboard movements error $error');
      }

      Logger.success('getDashboard ${batches.length} batches');

      return DashboardSummary(
        batches: batches,
        recentMovements: movements,
      );
    } catch (error) {
      Logger.error('getDashboard error $error');

      rethrow;
    }
  }

  @override
  Future<void> confirmFinal({
    required String batchId,
    required String answer,
    AppSpace space = AppSpace.pribadi,
  }) async {
    try {
      Logger.info('confirmFinal params: batchId $batchId, answer $answer');

      final batchRef = _batchesOf(space).doc(batchId);

      await firebaseFirestore.runTransaction((transaction) async {
        final snapshot = await transaction.get(batchRef);
        final data = snapshot.data();
        if (data == null) {
          // batch sudah habis/diarsipkan
          return;
        }

        if (answer == 'masih_ada') {
          transaction.update(batchRef, {
            'final_confirmation': answer,
            'updated': FieldValue.serverTimestamp(),
          });
          return;
        }

        // terpakai / dibuang: sisa stok dikeluarkan dan batch diarsipkan
        final quantity = _toDouble(data['quantity']);
        final reason =
            answer == 'dibuang' ? StockReason.discarded : StockReason.used;
        if (quantity > 0) {
          _addMovement(
            transaction: transaction,
            batchId: batchRef.id,
            batchData: data,
            type: reason.movementType,
            quantity: quantity,
            reason: reason.value,
            space: space,
          );
        }
        _archiveBatch(
          transaction: transaction,
          batchRef: batchRef,
          batchData: {...data, 'final_confirmation': answer},
          space: space,
        );
      });

      Logger.success('confirmFinal');
    } catch (error) {
      Logger.error('confirmFinal error $error');

      rethrow;
    }
  }

  @override
  Future<Map<AppSpace, List<ProductModel>>> getActiveBatchesAllSpaces() async {
    final result = <AppSpace, List<ProductModel>>{};
    for (final space in AppSpace.values) {
      try {
        final snapshot = await _batchesOf(space).get();
        result[space] = snapshot.docs.map((doc) {
          return ProductModel.fromJson(doc.data(), id: doc.id);
        }).where((batch) {
          return (batch.quantity ?? 0) > 0;
        }).toList();
      } catch (error) {
        Logger.error('getActiveBatchesAllSpaces $space error $error');
        result[space] = [];
      }
    }
    return result;
  }

  @override
  Future<List<StockMovementModel>> getMovements({int days = 90}) async {
    try {
      final since = Timestamp.fromDate(
        DateTime.now().subtract(Duration(days: days)),
      );
      final snapshot = await _userDocument
          .collection(_movementsName)
          .where('created', isGreaterThanOrEqualTo: since)
          .orderBy('created', descending: true)
          .limit(2000)
          .get();
      return snapshot.docs.map((doc) {
        return StockMovementModel.fromJson(doc.data(), id: doc.id);
      }).toList();
    } catch (error) {
      Logger.error('getMovements error $error');

      rethrow;
    }
  }

  /// Pindahkan batch ke lokasi lain (ruang aktif). Pilih batch lewat
  /// [batchIds], atau semua batch di lokasi [fromLocationId].
  /// Mengembalikan jumlah batch yang dipindah.
  @override
  Future<int> moveLocation({
    List<String>? batchIds,
    String? fromLocationId,
    required LocationModel to,
  }) async {
    try {
      Logger.info(
          'moveLocation batchIds $batchIds, from $fromLocationId, to ${to.id}');

      final docs = <DocumentSnapshot<Map<String, dynamic>>>[];
      if (batchIds != null) {
        for (final id in batchIds) {
          final doc = await _batchesCollection.doc(id).get();
          if (doc.exists) docs.add(doc);
        }
      } else if (fromLocationId != null) {
        final snapshot = await _batchesCollection
            .where('location.id', isEqualTo: fromLocationId)
            .get();
        docs.addAll(snapshot.docs);
      }

      final target = {
        'id': to.id,
        'location': to.location,
        'created': to.created,
        'updated': to.updated,
      };

      var writeBatch = firebaseFirestore.batch();
      var count = 0;
      var moved = 0;
      for (final doc in docs) {
        final data = doc.data() ?? {};
        final from = data['location'] is Map ? data['location']['location'] : null;
        if (data['location'] is Map && data['location']['id'] == to.id) {
          continue;
        }
        writeBatch.update(doc.reference, {
          'location': target,
          'updated': FieldValue.serverTimestamp(),
        });
        writeBatch.set(_userDocument.collection(_movementsName).doc(), {
          'batch_id': doc.id,
          'batch_code': data['batch_code'],
          'product_id': data['product_id'],
          'barcode': data['barcode'],
          'name': data['name'],
          'type': 'pindah',
          'quantity': _toDouble(data['quantity']),
          'reason': '${from ?? '-'} → ${to.location ?? '-'}',
          'created': FieldValue.serverTimestamp(),
        });
        count += 2;
        moved++;
        if (count >= 400) {
          await writeBatch.commit();
          writeBatch = firebaseFirestore.batch();
          count = 0;
        }
      }
      if (count > 0) {
        await writeBatch.commit();
      }

      Logger.success('moveLocation $moved');

      return moved;
    } catch (error) {
      Logger.error('moveLocation error $error');

      rethrow;
    }
  }

  @override
  Future<List<ProductModel>> getGlobalProducts({
    required int limit,
    String? startFromId,
    String? barcode,
  }) async {
    try {
      Logger.info(
          'getGlobalProducts params: limit $limit, startFromId $startFromId, barcode $barcode');

      final globalProductsCollection =
          firebaseFirestore.collection('global_products');

      // QUERY START
      Query<Map<String, dynamic>> query;

      // add limit
      query = globalProductsCollection.limit(limit);

      // if startFromId is not null, start after the document
      if (startFromId != null) {
        final startFromDocument =
            await globalProductsCollection.doc(startFromId).get();
        Logger.success(
            'getGlobalProducts startFromDocument $startFromDocument');

        query = query.startAfterDocument(startFromDocument);
      }

      // if barcode is not null, filter by barcode
      if (barcode != null) {
        query = query.where('barcode', isEqualTo: barcode);
      }
      Logger.info('getGlobalProducts query $query');
      // QUERY END

      // get products
      final products = await query.get();
      Logger.success('getGlobalProducts products $products');

      return products.docs.map((doc) {
        return ProductModel.fromJson(
          doc.data(),
          id: doc.id,
          productId: doc
              .id, // productId is the same as document id for global products
        );
      }).toList();
    } catch (error) {
      Logger.error('getGlobalProducts error $error');

      rethrow;
    }
  }

  @override
  Future<void> addProduct({
    required ProductModel product,
  }) async {
    try {
      Logger.info('addProduct product $product');

      final quantity = product.quantity ?? 0;

      // Satu barcode + satu tanggal kedaluwarsa = satu batch.
      // Jika batch seperti itu sudah ada, jumlahnya ditambah.
      DocumentReference<Map<String, dynamic>>? sameBatchRef;
      if (product.barcode != null && product.expiryDate != null) {
        final sameBarcode = await _batchesCollection
            .where('barcode', isEqualTo: product.barcode)
            .get();
        for (final doc in sameBarcode.docs) {
          final expiry = doc.data()['expiry_date'];
          if (expiry is Timestamp &&
              _isSameDay(expiry, product.expiryDate!)) {
            sameBatchRef = doc.reference;
            break;
          }
        }
      }

      final existingRef = sameBatchRef;
      await firebaseFirestore.runTransaction((transaction) async {
        if (existingRef != null) {
          final snapshot = await transaction.get(existingRef);
          final data = snapshot.data();
          if (data != null) {
            final oldQuantity = _toDouble(data['quantity']);
            transaction.update(existingRef, {
              'quantity': oldQuantity + quantity,
              'initial_quantity':
                  _toDouble(data['initial_quantity'] ?? oldQuantity) +
                      quantity,
              'updated': FieldValue.serverTimestamp(),
            });
            _addMovement(
              transaction: transaction,
              batchId: snapshot.id,
              batchData: data,
              type: 'masuk',
              quantity: quantity,
              reason: 'scan',
            );
            return;
          }
        }

        // batch baru dengan kode berurutan
        final userSnapshot = await transaction.get(_userDocument);
        final counter = _toInt(userSnapshot.data()?['batch_counter']) + 1;
        final batchRef = _batchesCollection.doc();
        final data = {
          ...product.addProductJson(),
          'batch_code': formatBatchCode(counter),
          'initial_quantity': quantity,
          'status': 'aktif',
          'created': product.created ?? FieldValue.serverTimestamp(),
          'updated': product.updated ?? FieldValue.serverTimestamp(),
        };

        transaction.set(batchRef, data);
        transaction.update(_userDocument, {'batch_counter': counter});
        _addMovement(
          transaction: transaction,
          batchId: batchRef.id,
          batchData: data,
          type: 'masuk',
          quantity: quantity,
          reason: 'scan',
        );
      });

      Logger.success('addProduct');
    } catch (error) {
      Logger.error('addProduct error $error');

      rethrow;
    }
  }

  @override
  Future<void> submitNewProduct({
    required ProductModel product,
    required File? frontImage,
    required File? backImage,
    Map<String, dynamic> extra = const {},
  }) async {
    try {
      Logger.info('submitNewProduct product $product');
      final space = sl<SpaceService>().current.value;

      final user = firebaseAuth.currentUser;
      final newProductsCollection =
          firebaseFirestore.collection('new_products');

      // submit new product
      final resultSubmitProduct = await newProductsCollection.add({
        ...product.newProductJson(
          creatorId: user?.uid, // for user who submit new product
          newSubmitStatus: 'pending', // add submit status
        ),
        // ruang asal pengajuan: barang yang disetujui masuk ke ruang ini
        'space': space.value,
        if (space == AppSpace.umkm) ...extra,
      });
      Logger.success(
          'submitNewProduct resultSubmitProduct $resultSubmitProduct');

      // upload photo to storage
      String? frontImageUrl;
      String? backImageUrl;
      if (frontImage != null) {
        frontImageUrl = await uploadImage(
          path: 'products/${resultSubmitProduct.id}',
          fileName: 'front',
          image: frontImage,
        );
      }
      Logger.success('submitNewProduct frontImageUrl $frontImageUrl');

      if (backImage != null) {
        backImageUrl = await uploadImage(
          path: 'products/${resultSubmitProduct.id}',
          fileName: 'back',
          image: backImage,
        );
      }
      Logger.success('submitNewProduct backImageUrl $backImageUrl');

      // update product with image url
      await resultSubmitProduct.update({
        'front_image_url': frontImageUrl,
        'back_image_url': backImageUrl,
      });
      Logger.success('submitNewProduct');
    } catch (error) {
      Logger.error('submitNewProduct error $error');

      // TODO: If error upload image, delete created product

      rethrow;
    }
  }

  Future<String> uploadImage({
    required String path,
    required String fileName,
    required File image,
  }) async {
    try {
      Logger.info('uploadImage path $path, fileName $fileName, image $image');

      // compress image
      final compressedImage = await imageCompressInfo.compressImage(
        file: image,
      );

      final ref = firebaseStorage.ref().child(path).child(fileName);
      final uploadTask = ref.putFile(
        compressedImage,
        SettableMetadata(contentType: 'image/jpeg'),
      );

      // upload image
      final snapshot = await uploadTask.whenComplete(() => null);
      final downloadUrl = await snapshot.ref.getDownloadURL();
      Logger.success('uploadImage downloadUrl $downloadUrl');

      return downloadUrl;
    } catch (error) {
      Logger.error('uploadImage error $error');

      rethrow;
    }
  }

  @override
  Future<List<ProductModel>> getSubmittedNewProducts({
    required int limit,
    String? startFromId,
    String? status,
  }) async {
    try {
      Logger.info(
          'getSubmittedNewProducts params: limit $limit, startFromId $startFromId, status $status');

      final newProductsCollection =
          firebaseFirestore.collection('new_products');

      final userId = firebaseAuth.currentUser?.uid;

      // QUERY START
      Query<Map<String, dynamic>> query;

      // filter by creator id
      query = newProductsCollection.where('creator_id', isEqualTo: userId);

      // add limit
      query = query.limit(limit);

      // if startFromId is not null, start after the document
      if (startFromId != null) {
        final startFromDocument =
            await newProductsCollection.doc(startFromId).get();
        Logger.success(
            'getSubmittedNewProducts startFromDocument $startFromDocument');

        query = query.startAfterDocument(startFromDocument);
      }

      // if status is not null, filter by status
      if (status != null) {
        query = query.where('status', isEqualTo: status);
      }
      Logger.info('getSubmittedNewProducts query $query');
      // QUERY END

      // get products
      final products = await query.get();
      Logger.success('getSubmittedNewProducts products $products');

      return products.docs.map((doc) {
        return ProductModel.fromJson(
          doc.data(),
          id: doc.id,
        );
      }).toList();
    } catch (error) {
      Logger.error('getSubmittedNewProducts error $error');

      rethrow;
    }
  }
}
