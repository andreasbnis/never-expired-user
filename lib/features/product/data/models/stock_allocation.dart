import 'product_model.dart';

/// Berapa banyak yang diambil dari satu batch saat stok keluar.
class StockAllocation {
  final ProductModel batch;
  final double quantity;

  const StockAllocation({
    required this.batch,
    required this.quantity,
  });

  /// Saran FEFO: ambil dari batch yang paling cepat kedaluwarsa dulu.
  /// [batches] harus sudah diurutkan dari kedaluwarsa paling awal.
  static List<StockAllocation> fefo({
    required List<ProductModel> batches,
    required double quantity,
  }) {
    final result = <StockAllocation>[];
    var rest = quantity;
    for (final batch in batches) {
      final available = batch.quantity ?? 0;
      final take = rest <= 0 ? 0.0 : (available < rest ? available : rest);
      result.add(StockAllocation(batch: batch, quantity: take));
      rest -= take;
    }
    return result;
  }
}

/// Alasan perubahan stok. Nilai [value] disimpan di Firestore.
enum StockReason {
  used('terpakai', 'keluar'),
  sold('terjual', 'keluar'),
  discarded('dibuang', 'penyesuaian'),
  damaged('rusak', 'penyesuaian'),
  lost('hilang', 'penyesuaian'),
  wrongInput('salah_input', 'penyesuaian');

  final String value;

  /// Jenis pergerakan stok: keluar atau penyesuaian.
  final String movementType;

  const StockReason(this.value, this.movementType);
}
