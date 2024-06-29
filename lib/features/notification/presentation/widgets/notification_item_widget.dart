import 'package:flutter/material.dart';

import '../../../../shared/configs/color_config.dart';
import '../../../../shared/configs/text_style_config.dart';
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
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 10,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            notification.title?.toCapitalize() ?? '',
            style: TextStyleConfig.title2.copyWith(
              color: ColorConfig.black2,
            ),
          ),
          if (notification.body != null && notification.body!.isNotEmpty) ...[
            const SizedBox(
              height: 10,
            ),
            Text(
              notification.body ?? '',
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
      ),
    );
  }
}
