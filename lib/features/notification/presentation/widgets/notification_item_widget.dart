import 'package:flutter/material.dart';

import '../../../../shared/configs/color_config.dart';
import '../../../../shared/configs/text_style_config.dart';
import '../../../../shared/extensions/context_parsing.dart';
import '../../../../shared/extensions/string_parsing.dart';
import '../../../../shared/extensions/timestamp_parsing.dart';
import '../../domain/entities/notification_entity.dart';

class NotificationItemWidget extends StatelessWidget {
  final NotificationEntity notification;

  const NotificationItemWidget({
    super.key,
    required this.notification,
  });

  @override
  Widget build(BuildContext context) {
    final approved = notification.type == 'new_product_approved';
    final recall = notification.type == 'recall';
    final title = approved
        ? context.locale.notifApprovedTitle
        : (notification.title ?? '').trim();
    final body = approved
        ? '${context.locale.notifApprovedPrefix} '
            '${(notification.productName ?? '').asDisplayName} '
            '${context.locale.notifApprovedSuffix}'
        : (notification.body ?? '').trim();
    final icon = recall
        ? Icons.warning_amber_rounded
        : approved
            ? Icons.check_circle_outline
            : Icons.notifications_none;
    final iconColor = recall
        ? Colors.red
        : approved
            ? Colors.green
            : ColorConfig.black3;

    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 10,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 2, right: 12),
            child: Icon(icon, color: iconColor, size: 26),
          ),
          Expanded(child: _content(context, title, body)),
        ],
      ),
    );
  }

  Widget _content(BuildContext context, String title, String body) {
    return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title.isNotEmpty)
          Text(
            title.asDisplayText,
            style: TextStyleConfig.title2.copyWith(
              color: ColorConfig.black2,
            ),
          ),
          if (body.isNotEmpty) ...[
            const SizedBox(
              height: 10,
            ),
            Text(
              body,
              style: TextStyleConfig.description4.copyWith(
                color: ColorConfig.black3,
              ),
            ),
          ],
          if (notification.created != null) ...[
            const SizedBox(
              height: 10,
            ),
            Row(
              children: [
                const Icon(
                  Icons.access_time,
                  color: ColorConfig.black3,
                  size: 16,
                ),
                const SizedBox(
                  width: 5,
                ),
                Expanded(
                  child: Text(
                    notification.created!.toDateApi ?? '',
                    style: TextStyleConfig.title6.copyWith(
                      color: ColorConfig.black3,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      );
  }
}
