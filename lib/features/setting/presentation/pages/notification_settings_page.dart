import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../../../core/notifications/expiry_reminder_service.dart';
import '../../../../service_locator.dart';
import '../../../../shared/configs/size_config.dart';
import '../../../../shared/configs/text_style_config.dart';
import '../../../../shared/extensions/context_parsing.dart';
import '../../../../shared/widgets/app_bars/app_bar_widget.dart';
import '../../../document/presentation/document_reminders.dart';
import '../../../product/domain/repositories/product_repository.dart';

/// Pengaturan pengingat kedaluwarsa: aktif/nonaktif dan jam kirim.
class NotificationSettingsPage extends StatefulWidget {
  const NotificationSettingsPage({super.key});

  @override
  State<NotificationSettingsPage> createState() =>
      _NotificationSettingsPageState();
}

class _NotificationSettingsPageState extends State<NotificationSettingsPage> {
  final _service = sl<ExpiryReminderService>();

  late bool _enabled = _service.isEnabled;
  bool? _emailEnabled;

  DocumentReference<Map<String, dynamic>> get _userDocument {
    return FirebaseFirestore.instance
        .collection('users')
        .doc(FirebaseAuth.instance.currentUser?.uid);
  }

  Future<void> _loadEmailSetting() async {
    try {
      final snapshot = await _userDocument.get();
      if (!mounted) return;
      setState(() {
        _emailEnabled = snapshot.data()?['email_reminder'] != false;
      });
    } catch (_) {}
  }

  Future<void> _onEmailChanged(bool value) async {
    setState(() => _emailEnabled = value);
    try {
      await _userDocument.update({'email_reminder': value});
    } catch (_) {
      if (mounted) setState(() => _emailEnabled = !value);
    }
  }
  int? _pending;

  @override
  void initState() {
    super.initState();

    _refreshPending();
    _loadEmailSetting();
  }

  Future<void> _refreshPending() async {
    final count = await _service.pendingCount();
    if (mounted) {
      setState(() => _pending = count);
    }
  }
  late TimeOfDay _time = TimeOfDay(hour: _service.hour, minute: _service.minute);

  String get _timeText {
    final h = _time.hour.toString().padLeft(2, '0');
    final m = _time.minute.toString().padLeft(2, '0');
    return '$h.$m';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget.defaultAppBar(
        context: context,
        title: context.locale.reminderSettings,
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(
          horizontal: SizeConfig.horizontalPadding,
          vertical: 12,
        ),
        children: [
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(
              context.locale.reminderEnabled,
              style: TextStyleConfig.title3,
            ),
            subtitle: Text(context.locale.reminderSchedule),
            value: _enabled,
            onChanged: _onEnabledChanged,
          ),
          const Divider(),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(
              context.locale.emailReminder,
              style: TextStyleConfig.title3,
            ),
            subtitle: Text(context.locale.emailReminderCaption),
            value: _emailEnabled ?? true,
            onChanged: _emailEnabled == null ? null : _onEmailChanged,
          ),
          const Divider(),
          ListTile(
            contentPadding: EdgeInsets.zero,
            enabled: _enabled,
            title: Text(
              context.locale.reminderTime,
              style: TextStyleConfig.title3,
            ),
            trailing: Text(
              _timeText,
              style: TextStyleConfig.title4,
            ),
            onTap: _onPickTime,
          ),
          const Divider(),
          // diagnostik: hanya di build debug
          if (kDebugMode)
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(
              context.locale.scheduledReminders,
              style: TextStyleConfig.title3,
            ),
            trailing: Text(
              _pending == null ? '…' : '$_pending',
              style: TextStyleConfig.title4,
            ),
            onTap: _refreshPending,
          ),
          if (kDebugMode && _service.lastError != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(
                _service.lastError!,
                style: const TextStyle(color: Colors.red, fontSize: 12),
              ),
            ),
          const SizedBox(height: 8),
          OutlinedButton(
            onPressed: _onTest,
            child: Text(context.locale.sendTestNotification),
          ),
        ],
      ),
    );
  }

  Future<void> _onEnabledChanged(bool value) async {
    setState(() => _enabled = value);
    await _service.setEnabled(value);
    if (value) {
      await _reschedule();
    }
  }

  Future<void> _onPickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _time,
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
          child: child!,
        );
      },
    );
    if (picked == null) {
      return;
    }
    setState(() => _time = picked);
    await _service.setTime(hour: picked.hour, minute: picked.minute);
    await _reschedule();
  }

  Future<void> _onTest() async {
    await _service.sendTest(
      title: context.locale.reminderTitle,
      body: context.locale.testNotificationBody,
    );
    await _refreshPending();
  }

  Future<void> _reschedule() async {
    try {
      final locale = context.locale;
      final texts = ReminderTexts(
        title: locale.reminderTitle,
        in6Months: locale.reminderIn6Months,
        in3Months: locale.reminderIn3Months,
        in1Month: locale.reminderIn1Month,
        in7Days: locale.reminderIn7Days,
        tomorrow: locale.reminderTomorrow,
        today: locale.reminderToday,
        usedUp: locale.answerUsedUp,
        discarded: locale.answerDiscarded,
        stillHave: locale.answerStillHave,
      );
      final documentsFuture = rescheduleDocumentReminders(context);
      final batchesBySpace =
          await sl<ProductRepository>().getActiveBatchesAllSpaces();
      await _service.reschedule(batchesBySpace: batchesBySpace, texts: texts);
      await documentsFuture;
      await _refreshPending();
    } catch (_) {
      // dijadwalkan ulang saat beranda dibuka
    }
  }
}
