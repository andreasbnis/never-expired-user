import 'package:cloud_firestore/cloud_firestore.dart';

/// Jenis dokumen yang didukung.
enum DocumentType {
  sim('sim'),
  stnk('stnk'),
  passport('paspor');

  final String value;

  const DocumentType(this.value);

  static DocumentType fromValue(String? value) {
    return DocumentType.values.firstWhere(
      (type) => type.value == value,
      orElse: () => DocumentType.sim,
    );
  }
}

/// Dokumen pribadi (users/{uid}/documents). Hanya jenis, label, dan
/// tanggal berlaku: tanpa nomor dokumen atau foto.
class DocumentModel {
  final String? id;
  final DocumentType type;
  final String? label;
  final Timestamp? expiryDate;

  const DocumentModel({
    this.id,
    required this.type,
    this.label,
    this.expiryDate,
  });

  factory DocumentModel.fromJson(Map<String, dynamic> json, {required String id}) {
    return DocumentModel(
      id: id,
      type: DocumentType.fromValue(json['type']),
      label: json['label'],
      expiryDate: json['expiry_date'] is Timestamp ? json['expiry_date'] : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'type': type.value,
      'label': (label ?? '').trim().isEmpty ? null : label!.trim(),
      'expiry_date': expiryDate,
      'quantity': 1,
      'updated': FieldValue.serverTimestamp(),
    };
  }
}
