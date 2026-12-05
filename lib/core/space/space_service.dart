import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Ruang data: Pribadi (rumah) atau UMKM (usaha). Datanya terpisah.
enum AppSpace {
  pribadi('pribadi', ''),
  umkm('umkm', 'umkm_');

  final String value;

  /// Awalan nama koleksi Firestore untuk ruang ini.
  final String collectionPrefix;

  const AppSpace(this.value, this.collectionPrefix);

  static AppSpace fromValue(String? value) {
    return value == umkm.value ? umkm : pribadi;
  }
}

/// Menyimpan ruang yang sedang aktif (diingat di HP).
class SpaceService {
  final SharedPreferences sharedPreferences;

  static const _key = 'active_space';

  late final ValueNotifier<AppSpace> current = ValueNotifier(
    AppSpace.fromValue(sharedPreferences.getString(_key)),
  );

  SpaceService({required this.sharedPreferences});

  Future<void> change(AppSpace space) async {
    if (current.value == space) {
      return;
    }
    await sharedPreferences.setString(_key, space.value);
    current.value = space;
  }
}
