import 'dart:io';

import 'package:excel/excel.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/space/space_service.dart';
import '../data/models/dashboard_summary.dart';
import '../data/models/product_model.dart';

String _date(DateTime? date) {
  if (date == null) return '';
  return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
}

String _dateTime(DateTime? date) {
  if (date == null) return '';
  return '${_date(date)} ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
}

/// Buat file Excel berisi stok aktif dan riwayat pergerakan, lalu
/// buka lembar "Bagikan" Android (simpan ke Drive, kirim WA, email, dll.).
Future<void> exportStockToExcel({
  required AppSpace space,
  required List<ProductModel> batches,
  required List<StockMovementModel> movements,
}) async {
  final excel = Excel.createExcel();
  final defaultSheet = excel.getDefaultSheet();

  // --- Lembar Stok ---
  final stock = excel['Stok'];
  stock.appendRow([
    'Kode Batch',
    'Nama Barang',
    'Barcode',
    'Kategori',
    'Lokasi',
    'Tgl Kedaluwarsa',
    'Sisa Hari',
    'Jumlah',
    'Isi per Satuan',
    'Satuan',
    'Harga Beli / Satuan',
    'Nilai Stok',
  ].map((text) => TextCellValue(text)).toList());

  for (final batch in batches) {
    final days = DashboardSummary.daysLeft(batch);
    final quantity = batch.quantity ?? 0;
    final price = batch.purchasePrice;
    stock.appendRow([
      TextCellValue(batch.batchCode ?? ''),
      TextCellValue(batch.name ?? ''),
      TextCellValue(batch.barcode ?? ''),
      TextCellValue(batch.category?.category ?? ''),
      TextCellValue(batch.location?.location ?? ''),
      TextCellValue(_date(batch.expiryDate?.toDate())),
      days == null ? TextCellValue('') : IntCellValue(days),
      DoubleCellValue(quantity),
      batch.weightPerUnit == null
          ? TextCellValue('')
          : DoubleCellValue(batch.weightPerUnit!),
      TextCellValue(batch.unit ?? ''),
      price == null ? TextCellValue('') : DoubleCellValue(price),
      price == null ? TextCellValue('') : DoubleCellValue(price * quantity),
    ]);
  }

  // --- Lembar Riwayat ---
  final history = excel['Riwayat'];
  history.appendRow([
    'Waktu',
    'Jenis',
    'Kode Batch',
    'Nama Barang',
    'Jumlah',
    'Alasan',
  ].map((text) => TextCellValue(text)).toList());
  for (final movement in movements) {
    history.appendRow([
      TextCellValue(_dateTime(movement.created?.toDate())),
      TextCellValue(movement.type ?? ''),
      TextCellValue(movement.batchCode ?? ''),
      TextCellValue(movement.name ?? ''),
      DoubleCellValue(movement.quantity),
      TextCellValue(movement.reason ?? ''),
    ]);
  }

  if (defaultSheet != null && defaultSheet != 'Stok') {
    excel.delete(defaultSheet);
  }
  excel.setDefaultSheet('Stok');

  final bytes = excel.save();
  if (bytes == null) {
    throw Exception('Gagal membuat file Excel');
  }

  final now = DateTime.now();
  final name =
      'never-expired-${space.value}-${_date(now)}-${now.hour.toString().padLeft(2, '0')}${now.minute.toString().padLeft(2, '0')}.xlsx';
  final directory = await getTemporaryDirectory();
  final file = File('${directory.path}/$name');
  await file.writeAsBytes(bytes, flush: true);

  await Share.shareXFiles(
    [
      XFile(
        file.path,
        mimeType:
            'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
      ),
    ],
    subject: name,
  );
}
