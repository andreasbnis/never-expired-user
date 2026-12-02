import 'package:flutter/material.dart';

import '../../../../shared/configs/size_config.dart';
import '../../../../shared/configs/text_style_config.dart';
import '../../../../shared/extensions/context_parsing.dart';
import '../../../../shared/widgets/app_bars/app_bar_widget.dart';
import '../../data/models/stock_allocation.dart';

/// Pilihan alasan saat jumlah batch berkurang.
class SelectStockReasonWidget extends StatelessWidget {
  final List<StockReason> reasons;

  const SelectStockReasonWidget({
    super.key,
    this.reasons = StockReason.values,
  });

  static String label(BuildContext context, StockReason reason) {
    switch (reason) {
      case StockReason.used:
        return context.locale.reasonUsed;
      case StockReason.sold:
        return context.locale.reasonSold;
      case StockReason.discarded:
        return context.locale.reasonDiscarded;
      case StockReason.damaged:
        return context.locale.reasonDamaged;
      case StockReason.lost:
        return context.locale.reasonLost;
      case StockReason.wrongInput:
        return context.locale.reasonWrongInput;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppBarWidget.bottomSheet(
          title: context.locale.selectReason,
          context: context,
          iconColor: Colors.black,
          titleColor: Colors.black,
          onClose: () => Navigator.of(context).pop(),
        ),
        ...reasons.map((reason) {
          return ListTile(
            contentPadding: EdgeInsets.symmetric(
              horizontal: SizeConfig.horizontalPadding,
            ),
            title: Text(
              label(context, reason),
              style: TextStyleConfig.title3,
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.of(context).pop(reason),
          );
        }),
        SizedBox(
          height: SizeConfig.bottomPadding,
        ),
      ],
    );
  }
}
