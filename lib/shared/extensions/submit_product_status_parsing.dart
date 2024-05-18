import 'package:flutter/material.dart';

import '../configs/color_config.dart';

enum SubmitProductStatus {
  pending,
  rejected,
  accepted,
}

extension SubmitProductStatusParsing on SubmitProductStatus {
  String get status {
    switch (this) {
      case SubmitProductStatus.pending:
        return 'Pending';
      case SubmitProductStatus.rejected:
        return 'Rejected';
      case SubmitProductStatus.accepted:
        return 'Accepted';
    }
  }

  Color get textColor {
    switch (this) {
      case SubmitProductStatus.pending:
        return ColorConfig.yellowPending;
      case SubmitProductStatus.rejected:
        return ColorConfig.redError;
      case SubmitProductStatus.accepted:
        return ColorConfig.greenSuccess;
    }
  }

  Color get backgroundColor {
    switch (this) {
      case SubmitProductStatus.pending:
        return ColorConfig.yellowPending.withOpacity(0.1);
      case SubmitProductStatus.rejected:
        return ColorConfig.redError.withOpacity(0.1);
      case SubmitProductStatus.accepted:
        return ColorConfig.greenSuccess.withOpacity(0.1);
    }
  }

  static SubmitProductStatus parse(String? status) {
    switch (status) {
      case 'pending':
        return SubmitProductStatus.pending;
      case 'rejected':
        return SubmitProductStatus.rejected;
      case 'accepted':
        return SubmitProductStatus.accepted;
      default:
        return SubmitProductStatus.pending;
    }
  }
}
