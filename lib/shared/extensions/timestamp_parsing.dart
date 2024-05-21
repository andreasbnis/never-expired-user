import 'package:cloud_firestore/cloud_firestore.dart';

extension TimestampParsing on Timestamp? {
  DateTime? get toDateTime {
    if (this == null) return null;

    return this!.toDate();
  }
}
