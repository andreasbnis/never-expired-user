import 'dart:convert';

import 'package:flutter/services.dart';

/// Satu wilayah resmi Kemendagri (kode + nama).
class Wilayah {
  final String code;
  final String name;

  const Wilayah(this.code, this.name);

  String get parentCode {
    final i = code.lastIndexOf('.');
    return i < 0 ? '' : code.substring(0, i);
  }
}

/// Daftar wilayah resmi Kemendagri (provinsi, kabupaten/kota, kecamatan),
/// dari aset `assets/data/wilayah.json` (Kepmendagri No 300.2.2-2430/2025).
class WilayahRepository {
  List<Wilayah>? _provinces;
  List<Wilayah>? _cities;
  List<Wilayah>? _districts;

  Future<void> _ensure() async {
    if (_districts != null) return;
    final raw = await rootBundle.loadString('assets/data/wilayah.json');
    final map = jsonDecode(raw) as Map<String, dynamic>;
    List<Wilayah> list(String key) => (map[key] as List)
        .map((e) => Wilayah(e[0] as String, e[1] as String))
        .toList();
    _provinces = list('provinsi');
    _cities = list('kabkota');
    _districts = list('kecamatan');
  }

  Future<List<Wilayah>> provinces() async {
    await _ensure();
    return _provinces!;
  }

  Future<List<Wilayah>> cities(String provinceCode) async {
    await _ensure();
    return _cities!.where((c) => c.parentCode == provinceCode).toList();
  }

  Future<List<Wilayah>> districts(String cityCode) async {
    await _ensure();
    return _districts!.where((d) => d.parentCode == cityCode).toList();
  }

  Future<Wilayah?> byCode(String code) async {
    await _ensure();
    for (final list in [_provinces!, _cities!, _districts!]) {
      for (final w in list) {
        if (w.code == code) return w;
      }
    }
    return null;
  }

  static final _prefix = RegExp(
    r'^(provinsi|daerah khusus ibukota|daerah khusus|daerah istimewa|'
    r'kabupaten administrasi|kota administrasi|kabupaten|kab\.?|kota|'
    r'kecamatan|kec\.?|distrik)\s+',
  );

  /// Nama dinormalkan untuk dicocokkan: huruf kecil, tanpa awalan jenis
  /// wilayah dan tanpa tanda baca. "Kota Administrasi Jakarta Selatan" →
  /// "jakartaselatan".
  static String normalize(String value) {
    var s = value.toLowerCase().trim();
    for (var i = 0; i < 2; i++) {
      s = s.replaceFirst(_prefix, '');
    }
    return s.replaceAll(RegExp(r'[^a-z0-9]'), '');
  }

  /// Cocokkan hasil GPS (nama bebas dari HP) ke kecamatan resmi.
  /// Mengembalikan [provinsi, kab/kota, kecamatan] atau null bila tidak yakin.
  Future<List<Wilayah>?> match({
    required String province,
    required String city,
    required String district,
  }) async {
    await _ensure();
    final nd = normalize(district);
    final nc = normalize(city);
    final np = normalize(province);
    if (nd.isEmpty) return null;

    final provCodes = _provinces!
        .where((p) => np.isNotEmpty &&
            (normalize(p.name) == np ||
                normalize(p.name).contains(np) ||
                np.contains(normalize(p.name))))
        .map((p) => p.code)
        .toSet();

    final cityCandidates = _cities!.where((c) {
      if (provCodes.isNotEmpty && !provCodes.contains(c.parentCode)) {
        return false;
      }
      final n = normalize(c.name);
      return nc.isNotEmpty && (n == nc || n.contains(nc) || nc.contains(n));
    }).map((c) => c.code).toSet();

    final districtHits = _districts!.where((d) {
      if (normalize(d.name) != nd) return false;
      if (cityCandidates.isNotEmpty) {
        return cityCandidates.contains(d.parentCode);
      }
      if (provCodes.isNotEmpty) {
        return provCodes.contains(d.parentCode.split('.').first);
      }
      return true;
    }).toList();

    if (districtHits.length != 1) return null;
    final d = districtHits.first;
    final c = _cities!.firstWhere((x) => x.code == d.parentCode);
    final p = _provinces!.firstWhere((x) => x.code == c.parentCode);
    return [p, c, d];
  }
}
