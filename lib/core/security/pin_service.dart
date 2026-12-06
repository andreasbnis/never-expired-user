import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// PIN aplikasi 6 digit. Disimpan hanya di HP (sebagai hash + salt),
/// tidak pernah dikirim ke server.
class PinService {
  final SharedPreferences sharedPreferences;

  static const _hashKey = 'pin_hash';
  static const _saltKey = 'pin_salt';
  static const _failKey = 'pin_failed';
  static const maxAttempts = 5;

  PinService({required this.sharedPreferences});

  /// Sudah dibuka di sesi ini (tidak perlu PIN lagi sampai app ditinggal).
  bool unlocked = false;
  DateTime? pausedAt;

  bool get isEnabled => sharedPreferences.getString(_hashKey) != null;

  int get failedAttempts => sharedPreferences.getInt(_failKey) ?? 0;

  String _hash(String pin, String salt) {
    return sha256.convert(utf8.encode('$salt:$pin')).toString();
  }

  Future<void> setPin(String pin) async {
    final random = Random.secure();
    final salt = base64Url.encode(List.generate(16, (_) => random.nextInt(256)));
    await sharedPreferences.setString(_saltKey, salt);
    await sharedPreferences.setString(_hashKey, _hash(pin, salt));
    await sharedPreferences.setInt(_failKey, 0);
    unlocked = true;
  }

  /// Cek PIN. Mengembalikan true bila benar.
  Future<bool> verify(String pin) async {
    final salt = sharedPreferences.getString(_saltKey) ?? '';
    final ok = sharedPreferences.getString(_hashKey) == _hash(pin, salt);
    if (ok) {
      await sharedPreferences.setInt(_failKey, 0);
      unlocked = true;
    } else {
      await sharedPreferences.setInt(_failKey, failedAttempts + 1);
    }
    return ok;
  }

  Future<void> clear() async {
    await sharedPreferences.remove(_hashKey);
    await sharedPreferences.remove(_saltKey);
    await sharedPreferences.remove(_failKey);
    unlocked = false;
  }

  /// Perlu minta PIN? (aktif, belum dibuka, atau ditinggal > 1 menit)
  bool get needsUnlock {
    if (!isEnabled) return false;
    if (!unlocked) return true;
    final paused = pausedAt;
    if (paused != null &&
        DateTime.now().difference(paused) > const Duration(minutes: 1)) {
      unlocked = false;
      return true;
    }
    return false;
  }
}
