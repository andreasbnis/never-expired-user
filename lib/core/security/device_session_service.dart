import 'dart:async';
import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Satu perangkat aktif per akun.
///
/// Setiap instalasi aplikasi punya ID acak. Saat login, ID ini dicatat di
/// users/{uid}.active_device. Perangkat lain yang ID-nya berbeda akan
/// dikeluarkan saat dibuka atau saat sedang dipakai.
class DeviceSessionService {
  final SharedPreferences sharedPreferences;

  static const _key = 'device_id';
  static const anotherDeviceMessage =
      'Akun ini sudah dipakai di perangkat lain. Silakan login lagi untuk memakainya di HP ini.';

  DeviceSessionService({required this.sharedPreferences});

  String get deviceId {
    final saved = sharedPreferences.getString(_key);
    if (saved != null && saved.isNotEmpty) {
      return saved;
    }
    final random = Random.secure();
    final id = List.generate(16, (_) => random.nextInt(256))
        .map((value) => value.toRadixString(16).padLeft(2, '0'))
        .join();
    sharedPreferences.setString(_key, id);
    return id;
  }

  Map<String, dynamic> get activeDeviceJson {
    return {
      'id': deviceId,
      'platform': 'android',
      'since': FieldValue.serverTimestamp(),
    };
  }

  /// true bila akun tidak sedang aktif di perangkat lain.
  bool isThisDevice(Map<String, dynamic>? userData) {
    final active = userData?['active_device'];
    if (active is! Map) {
      return true;
    }
    return active['id'] == null || active['id'] == deviceId;
  }

  StreamSubscription? _subscription;

  /// Pantau dokumen user; panggil [onKicked] bila akun dipakai di perangkat lain.
  void watch({
    required DocumentReference<Map<String, dynamic>> userDocument,
    required void Function() onKicked,
  }) {
    _subscription?.cancel();
    _subscription = userDocument.snapshots().listen((snapshot) {
      if (!isThisDevice(snapshot.data())) {
        _subscription?.cancel();
        _subscription = null;
        onKicked();
      }
    }, onError: (_) {});
  }

  void stopWatching() {
    _subscription?.cancel();
    _subscription = null;
  }
}
