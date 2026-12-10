import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Wilayah pengguna (provinsi, kota/kabupaten, kecamatan).
///
/// Hanya NAMA wilayah yang disimpan di `users/{uid}.region`, tidak pernah
/// titik koordinat. Dipakai untuk rekap tren anonim per kecamatan di admin.
class UserRegion {
  final String province;
  final String city;
  final String district;
  final String source; // 'gps' | 'manual'

  const UserRegion({
    required this.province,
    required this.city,
    required this.district,
    required this.source,
  });

  bool get isEmpty => city.isEmpty && district.isEmpty;

  String get label {
    final parts = [district, city, province].where((e) => e.isNotEmpty);
    return parts.isEmpty ? '-' : parts.join(', ');
  }

  factory UserRegion.fromMap(Map<String, dynamic>? map) {
    String s(String key) => (map?[key] as String?)?.trim() ?? '';
    return UserRegion(
      province: s('province'),
      city: s('city'),
      district: s('district'),
      source: s('source'),
    );
  }
}

enum RegionDetectResult { saved, permissionDenied, serviceOff, notFound, failed }

class RegionService {
  static const _promptKey = 'region_prompt_shown';

  DocumentReference<Map<String, dynamic>>? get _userDoc {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return null;
    return FirebaseFirestore.instance.collection('users').doc(uid);
  }

  Future<UserRegion> load() async {
    final doc = await _userDoc?.get();
    return UserRegion.fromMap(doc?.data()?['region'] as Map<String, dynamic>?);
  }

  Future<void> save(UserRegion region) async {
    await _userDoc?.set({
      'region': {
        'province': region.province.trim(),
        'city': region.city.trim(),
        'district': region.district.trim(),
        'source': region.source,
        'updated': FieldValue.serverTimestamp(),
      },
    }, SetOptions(merge: true));
  }

  /// Ambil lokasi kasar dari GPS/jaringan, ubah ke nama wilayah, lalu simpan.
  Future<RegionDetectResult> detectAndSave() async {
    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        return RegionDetectResult.serviceOff;
      }
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        return RegionDetectResult.permissionDenied;
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.low,
          timeLimit: Duration(seconds: 20),
        ),
      );

      await setLocaleIdentifier('id_ID');
      final places = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );
      if (places.isEmpty) return RegionDetectResult.notFound;
      final p = places.first;

      final region = UserRegion(
        province: p.administrativeArea ?? '',
        city: p.subAdministrativeArea ?? '',
        district: (p.locality?.isNotEmpty ?? false)
            ? p.locality!
            : (p.subLocality ?? ''),
        source: 'gps',
      );
      if (region.isEmpty) return RegionDetectResult.notFound;
      await save(region);
      return RegionDetectResult.saved;
    } catch (_) {
      return RegionDetectResult.failed;
    }
  }

  /// Ajakan mengisi wilayah cukup ditampilkan sekali per perangkat.
  Future<bool> shouldPrompt() async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getBool(_promptKey) ?? false) return false;
    final region = await load();
    return region.isEmpty;
  }

  Future<void> markPrompted() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_promptKey, true);
  }
}
