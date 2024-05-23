import 'package:cloud_firestore/cloud_firestore.dart';

import 'date_time_parsing.dart';

extension TimestampParsing on Timestamp? {
  DateTime? get toDateTime {
    if (this == null) return null;

    return this!.toDate();
  }

  String? get toDateApi {
    if (this == null) return null;

    final date = this!.toDate();

    return date.toDateApi;
  }
}
