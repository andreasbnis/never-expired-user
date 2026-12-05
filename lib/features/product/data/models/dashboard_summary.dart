import 'package:cloud_firestore/cloud_firestore.dart';

import 'product_model.dart';

/// Satu catatan pergerakan stok (users/{uid}/stock_movements).
class StockMovementModel {
  final String id;
  final String? batchCode;
  final String? name;
  final String? type; // masuk / keluar / penyesuaian
  final double quantity;
  final String? reason;
  final Timestamp? created;

  const StockMovementModel({
    required this.id,
    this.batchCode,
    this.name,
    this.type,
    this.quantity = 0,
    this.reason,
    this.created,
  });

  factory StockMovementModel.fromJson(
    Map<String, dynamic> json, {
    required String id,
  }) {
    final quantity = json['quantity'];
    return StockMovementModel(
      id: id,
      batchCode: json['batch_code'],
      name: json['name'],
      type: json['type'],
      quantity: quantity is num ? quantity.toDouble() : 0,
      reason: json['reason'],
      created: json['created'] is Timestamp ? json['created'] : null,
    );
  }
}

/// Angka-angka untuk dashboard beranda.
class DashboardSummary {
  /// Semua batch aktif, urut dari kedaluwarsa paling awal.
  final List<ProductModel> batches;
  final List<StockMovementModel> recentMovements;

  const DashboardSummary({
    required this.batches,
    required this.recentMovements,
  });

  static DateTime _today() {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  /// Selisih hari dari hari ini ke tanggal kedaluwarsa (negatif = sudah lewat).
  static int? daysLeft(ProductModel batch) {
    final expiry = batch.expiryDate?.toDate();
    if (expiry == null) {
      return null;
    }
    final day = DateTime(expiry.year, expiry.month, expiry.day);
    return day.difference(_today()).inDays;
  }

  /// Total Item = barang (barcode) unik dengan stok aktif.
  int get totalItems {
    return batches.map((batch) => batch.barcode ?? batch.id).toSet().length;
  }

  /// Total Batch = batch aktif.
  int get totalBatches => batches.length;

  int _count(bool Function(int days) test) {
    return batches.where((batch) {
      final days = daysLeft(batch);
      return days != null && test(days);
    }).length;
  }

  /// Kedaluwarsa dalam 7 hari terakhir.
  int get expiredLast7Days => _count((days) => days < 0 && days >= -7);

  int get within0To7Days => _count((days) => days >= 0 && days <= 7);

  int get within8To30Days => _count((days) => days >= 8 && days <= 30);

  /// Nilai stok (jumlah × harga beli), hanya batch yang punya harga.
  double get stockValue {
    return batches.fold(0, (sum, batch) {
      return sum + (batch.quantity ?? 0) * (batch.purchasePrice ?? 0);
    });
  }

  /// Nilai stok berisiko: sudah kedaluwarsa (7 hari terakhir) atau
  /// kedaluwarsa dalam 30 hari.
  double get riskValue {
    return batches.where((batch) {
      final days = daysLeft(batch);
      return days != null && days >= -7 && days <= 30;
    }).fold(0, (sum, batch) {
      return sum + (batch.quantity ?? 0) * (batch.purchasePrice ?? 0);
    });
  }

  /// Lima batch dengan kedaluwarsa terdekat.
  List<ProductModel> get nearest => batches.take(5).toList();

  /// Satu batch per barang, untuk memilih barang saat stok keluar.
  List<ProductModel> get products {
    final seen = <String>{};
    final result = <ProductModel>[];
    for (final batch in batches) {
      final key = batch.barcode ?? batch.id ?? '';
      if (seen.add(key)) {
        result.add(batch);
      }
    }
    result.sort((a, b) => (a.name ?? '').compareTo(b.name ?? ''));
    return result;
  }
}
