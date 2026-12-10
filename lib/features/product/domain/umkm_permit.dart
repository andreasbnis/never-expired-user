/// Legalitas produk yang diajukan dari ruang UMKM.
class UmkmPermit {
  UmkmPermit._();

  static const none = 'none';
  static const pirt = 'pirt';
  static const bpomMd = 'bpom_md';
  static const bpomMl = 'bpom_ml';
  static const other = 'other';

  static const all = [none, pirt, bpomMd, bpomMl, other];

  /// Barcode sementara buatan aplikasi diawali angka 2 (13 digit).
  static bool isTempBarcode(String barcode) {
    return barcode.length == 13 && barcode.startsWith('2');
  }

  static Map<String, dynamic> submissionFields({
    required String permitType,
    required String permitNumber,
    required bool selfMade,
  }) {
    final type = permitType.isEmpty ? none : permitType;
    return {
      'permit_type': type,
      'permit_number': type == none ? null : permitNumber.trim(),
      'self_made': selfMade,
    };
  }
}
