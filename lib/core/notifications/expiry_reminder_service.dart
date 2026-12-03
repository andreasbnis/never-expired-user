import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

import '../../features/document/data/document_model.dart';
import '../space/space_service.dart';
import '../../features/product/data/models/product_model.dart';
import '../observers/logger.dart';

/// Teks notifikasi (diambil dari l10n oleh pemanggil yang punya context).
class ReminderTexts {
  final String title;
  final String in6Months;
  final String in3Months;
  final String in1Month;
  final String in7Days;
  final String tomorrow;
  final String today;
  final String usedUp;
  final String discarded;
  final String stillHave;

  const ReminderTexts({
    required this.title,
    required this.in6Months,
    required this.in3Months,
    required this.in1Month,
    required this.in7Days,
    required this.tomorrow,
    required this.today,
    required this.usedUp,
    required this.discarded,
    required this.stillHave,
  });
}

/// Jawaban user atas pertanyaan "Barang ini masih ada?".
class ReminderAnswer {
  final String batchId;
  final AppSpace space;

  /// terpakai / dibuang / masih_ada
  final String answer;

  const ReminderAnswer({
    required this.batchId,
    required this.answer,
    this.space = AppSpace.pribadi,
  });
}

/// Pengingat kedaluwarsa yang dijadwalkan di HP (tetap jalan saat offline):
/// H-6 bulan, H-3 bulan, H-1 bulan, H-7 hari, H-1 hari, dan hari H.
class ExpiryReminderService {
  final FlutterLocalNotificationsPlugin plugin;
  final SharedPreferences sharedPreferences;

  ExpiryReminderService({
    required this.plugin,
    required this.sharedPreferences,
  });

  static const _channelId = 'expiry_reminder';
  static const _payloadPrefix = 'expiry|';
  static const _documentPrefix = 'document|';
  static const _enabledKey = 'reminder_enabled';
  static const _hourKey = 'reminder_hour';
  static const _minuteKey = 'reminder_minute';

  /// Batas jumlah notifikasi terjadwal (Android membatasi jumlah alarm).
  static const _maxScheduled = 100;

  static const _actionUsedUp = 'terpakai';
  static const _actionDiscarded = 'dibuang';
  static const _actionStillHave = 'masih_ada';

  /// Jawaban yang menunggu diproses (misal app dibuka dari tombol notifikasi).
  final ValueNotifier<ReminderAnswer?> pendingAnswer = ValueNotifier(null);

  bool _initialized = false;

  /// Untuk diagnosis di halaman pengaturan.
  String? lastError;
  int lastScheduledCount = 0;

  Future<int> pendingCount() async {
    try {
      final pending = await plugin.pendingNotificationRequests();
      return pending
          .where((request) =>
              (request.payload ?? '').startsWith(_payloadPrefix) ||
              (request.payload ?? '').startsWith(_documentPrefix))
          .length;
    } catch (error) {
      lastError = '$error';
      return 0;
    }
  }

  NotificationDetails _details({String? body}) {
    return NotificationDetails(
      android: AndroidNotificationDetails(
        _channelId,
        'Pengingat kedaluwarsa',
        channelDescription: 'Pengingat sebelum barang kedaluwarsa',
        importance: Importance.high,
        priority: Priority.high,
        styleInformation: body == null ? null : BigTextStyleInformation(body),
      ),
      iOS: const DarwinNotificationDetails(),
    );
  }

  /// Notifikasi uji: satu langsung muncul, satu lagi 1 menit kemudian (terjadwal).
  Future<void> sendTest({required String title, required String body}) async {
    if (!_initialized) {
      await init();
    }
    try {
      await plugin.show(999001, title, body, _details(body: body));
      await plugin.zonedSchedule(
        999002,
        title,
        '$body (1 min)',
        tz.TZDateTime.from(
          DateTime.now().add(const Duration(minutes: 1)).toUtc(),
          tz.UTC,
        ),
        _details(body: '$body (1 min)'),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
      );
      lastError = null;
    } catch (error) {
      lastError = '$error';
      Logger.error('ExpiryReminderService sendTest error $error');
    }
  }

  bool get isEnabled => sharedPreferences.getBool(_enabledKey) ?? true;
  int get hour => sharedPreferences.getInt(_hourKey) ?? 8;
  int get minute => sharedPreferences.getInt(_minuteKey) ?? 0;

  Future<void> setEnabled(bool value) async {
    await sharedPreferences.setBool(_enabledKey, value);
    if (!value) {
      await cancelAll();
    }
  }

  Future<void> setTime({required int hour, required int minute}) async {
    await sharedPreferences.setInt(_hourKey, hour);
    await sharedPreferences.setInt(_minuteKey, minute);
  }

  Future<void> init() async {
    if (_initialized) {
      return;
    }
    try {
      tz_data.initializeTimeZones();

      const settings = InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        iOS: DarwinInitializationSettings(),
      );
      await plugin.initialize(
        settings,
        onDidReceiveNotificationResponse: _onResponse,
      );

      final android = plugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();
      await android?.createNotificationChannel(
        const AndroidNotificationChannel(
          _channelId,
          'Pengingat kedaluwarsa',
          description: 'Pengingat sebelum barang kedaluwarsa',
          importance: Importance.high,
        ),
      );
      await android?.requestNotificationsPermission();

      // app dibuka dari tombol di notifikasi
      final launch = await plugin.getNotificationAppLaunchDetails();
      final response = launch?.notificationResponse;
      if (launch?.didNotificationLaunchApp == true && response != null) {
        _onResponse(response);
      }

      _initialized = true;
      Logger.success('ExpiryReminderService initialized');
    } catch (error) {
      lastError = '$error';
      Logger.error('ExpiryReminderService init error $error');
    }
  }

  void _onResponse(NotificationResponse response) {
    final payload = response.payload ?? '';
    if (!payload.startsWith(_payloadPrefix)) {
      return;
    }
    // format: expiry|<ruang>|<batchId>|<titik>  (format lama: expiry|<batchId>|<titik>)
    final parts = payload.substring(_payloadPrefix.length).split('|');
    final hasSpace = parts.length >= 3;
    final space = hasSpace ? AppSpace.fromValue(parts[0]) : AppSpace.pribadi;
    final batchId = hasSpace ? parts[1] : parts.first;
    final action = response.actionId;
    if (batchId.isEmpty ||
        (action != _actionUsedUp &&
            action != _actionDiscarded &&
            action != _actionStillHave)) {
      return;
    }
    pendingAnswer.value = ReminderAnswer(
      batchId: batchId,
      answer: action!,
      space: space,
    );
  }

  /// Hapus semua pengingat kedaluwarsa yang sudah terjadwal.
  Future<void> cancelAll() async {
    await _cancelPrefix(_payloadPrefix);
    await _cancelPrefix(_documentPrefix);
  }

  Future<void> _cancelPrefix(String prefix) async {
    try {
      final pending = await plugin.pendingNotificationRequests();
      for (final request in pending) {
        if ((request.payload ?? '').startsWith(prefix)) {
          await plugin.cancel(request.id);
        }
      }
    } catch (error) {
      Logger.error('ExpiryReminderService cancel error $error');
    }
  }

  /// Jadwalkan ulang pengingat dokumen (SIM/STNK/Paspor).
  /// Di layar kunci isinya disembunyikan (visibility private).
  Future<void> rescheduleDocuments({
    required List<DocumentModel> documents,
    required String title,
    required Map<DocumentType, String> typeNames,
    required ReminderTexts texts,
    required String tomorrow,
    required String today,
  }) async {
    if (!_initialized) {
      await init();
    }
    await _cancelPrefix(_documentPrefix);
    if (!isEnabled) {
      return;
    }

    try {
      final now = DateTime.now();
      var count = 0;
      for (final document in documents) {
        final id = document.id;
        final expiry = document.expiryDate?.toDate();
        if (id == null || expiry == null) {
          continue;
        }
        final day = DateTime(expiry.year, expiry.month, expiry.day);
        final label = (document.label ?? '').trim();
        final name = label.isEmpty ? typeNames[document.type] ?? '' : label;
        final points = <(DateTime, String)>[
          (_addMonths(day, -6), texts.in6Months),
          (_addMonths(day, -3), texts.in3Months),
          (_addMonths(day, -1), texts.in1Month),
          (day.subtract(const Duration(days: 7)), texts.in7Days),
          (day.subtract(const Duration(days: 1)), tomorrow),
          (day, today),
        ];

        for (var index = 0; index < points.length; index++) {
          final (date, text) = points[index];
          final at = DateTime(date.year, date.month, date.day, hour, minute);
          if (!at.isAfter(now)) {
            continue;
          }
          final body = '$name $text';
          await plugin.zonedSchedule(
            0x40000000 + ((id.hashCode & 0x7FFFFF) * 8) + index,
            title,
            body,
            tz.TZDateTime.from(at.toUtc(), tz.UTC),
            NotificationDetails(
              android: AndroidNotificationDetails(
                _channelId,
                'Pengingat kedaluwarsa',
                channelDescription: 'Pengingat sebelum barang kedaluwarsa',
                importance: Importance.high,
                priority: Priority.high,
                visibility: NotificationVisibility.private,
                styleInformation: BigTextStyleInformation(body),
              ),
              iOS: const DarwinNotificationDetails(),
            ),
            payload: '$_documentPrefix$id|$index',
            androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
            uiLocalNotificationDateInterpretation:
                UILocalNotificationDateInterpretation.absoluteTime,
          );
          count++;
        }
      }
      Logger.success('ExpiryReminderService scheduled $count document reminders');
    } catch (error) {
      lastError = '$error';
      Logger.error('ExpiryReminderService rescheduleDocuments error $error');
    }
  }

  static DateTime _addMonths(DateTime date, int months) {
    final target = DateTime(date.year, date.month + months, 1);
    final lastDay = DateTime(target.year, target.month + 1, 0).day;
    final day = date.day > lastDay ? lastDay : date.day;
    return DateTime(target.year, target.month, day);
  }

  /// Jadwalkan ulang semua pengingat dari daftar batch aktif.
  /// Batch yang sudah habis otomatis tidak dijadwalkan lagi.
  Future<void> reschedule({
    required Map<AppSpace, List<ProductModel>> batchesBySpace,
    required ReminderTexts texts,
  }) async {
    if (!_initialized) {
      await init();
    }
    await _cancelPrefix(_payloadPrefix);
    if (!isEnabled) {
      return;
    }

    try {
      final now = DateTime.now();
      final items = <_Reminder>[];

      for (final entry in batchesBySpace.entries) {
       final space = entry.key;
       for (final batch in entry.value) {
        final id = batch.id;
        final expiry = batch.expiryDate?.toDate();
        if (id == null || expiry == null || (batch.quantity ?? 0) <= 0) {
          continue;
        }
        final day = DateTime(expiry.year, expiry.month, expiry.day);
        final points = <int, (DateTime, String, bool)>{
          0: (_addMonths(day, -6), texts.in6Months, false),
          1: (_addMonths(day, -3), texts.in3Months, false),
          2: (_addMonths(day, -1), texts.in1Month, false),
          3: (day.subtract(const Duration(days: 7)), texts.in7Days, false),
          4: (day.subtract(const Duration(days: 1)), texts.tomorrow, true),
          5: (day, texts.today, true),
        };

        final name = space == AppSpace.umkm
            ? '[UMKM] ${batch.name ?? ''}'
            : batch.name ?? '';
        final code = batch.batchCode == null ? '' : ' (${batch.batchCode})';

        points.forEach((index, point) {
          final (date, text, ask) = point;
          final at = DateTime(date.year, date.month, date.day, hour, minute);
          if (at.isAfter(now)) {
            items.add(_Reminder(
              id: ((id.hashCode & 0x7FFFFF) * 8) + index,
              at: at,
              body: '$name$code $text',
              payload: '$_payloadPrefix${space.value}|$id|$index',
              ask: ask,
            ));
          }
        });
       }
      }

      // yang paling dekat dulu, dibatasi jumlahnya
      items.sort((a, b) => a.at.compareTo(b.at));

      for (final item in items.take(_maxScheduled)) {
        await plugin.zonedSchedule(
          item.id,
          texts.title,
          item.body,
          tz.TZDateTime.from(item.at.toUtc(), tz.UTC),
          NotificationDetails(
            android: AndroidNotificationDetails(
              _channelId,
              'Pengingat kedaluwarsa',
              channelDescription: 'Pengingat sebelum barang kedaluwarsa',
              importance: Importance.high,
              priority: Priority.high,
              styleInformation: BigTextStyleInformation(item.body),
              actions: item.ask
                  ? [
                      AndroidNotificationAction(
                        _actionUsedUp,
                        texts.usedUp,
                        showsUserInterface: true,
                        cancelNotification: true,
                      ),
                      AndroidNotificationAction(
                        _actionDiscarded,
                        texts.discarded,
                        showsUserInterface: true,
                        cancelNotification: true,
                      ),
                      AndroidNotificationAction(
                        _actionStillHave,
                        texts.stillHave,
                        showsUserInterface: true,
                        cancelNotification: true,
                      ),
                    ]
                  : null,
            ),
            iOS: const DarwinNotificationDetails(),
          ),
          payload: item.payload,
          androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
          uiLocalNotificationDateInterpretation:
              UILocalNotificationDateInterpretation.absoluteTime,
        );
      }

      lastScheduledCount = items.take(_maxScheduled).length;
      lastError = null;
      Logger.success(
          'ExpiryReminderService scheduled $lastScheduledCount reminders');
    } catch (error) {
      lastError = '$error';
      Logger.error('ExpiryReminderService reschedule error $error');
    }
  }
}

class _Reminder {
  final int id;
  final DateTime at;
  final String body;
  final String payload;
  final bool ask;

  const _Reminder({
    required this.id,
    required this.at,
    required this.body,
    required this.payload,
    required this.ask,
  });
}
