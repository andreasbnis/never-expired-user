import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

import '../../core/region/region_service.dart';
import '../../core/region/wilayah_repository.dart';
import '../../core/utils/toast_info.dart';
import '../../service_locator.dart';
import '../../shared/configs/size_config.dart';
import '../../shared/configs/toast_type_parsing.dart';
import '../../shared/extensions/context_parsing.dart';
import '../../shared/widgets/app_bars/app_bar_widget.dart';

/// Settings > Wilayah: kecamatan pengguna, terisi dari GPS atau manual.
class RegionPage extends StatefulWidget {
  const RegionPage({super.key});

  @override
  State<RegionPage> createState() => _RegionPageState();
}

class _RegionPageState extends State<RegionPage> {
  final _service = sl<RegionService>();
  UserRegion? _region;
  Wilayah? _province;
  Wilayah? _city;
  Wilayah? _district;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final region = await _service.load();
    final repo = _service.wilayah;
    final province = region.provinceCode.isEmpty
        ? null
        : await repo.byCode(region.provinceCode);
    final city =
        region.cityCode.isEmpty ? null : await repo.byCode(region.cityCode);
    final district = region.districtCode.isEmpty
        ? null
        : await repo.byCode(region.districtCode);
    if (!mounted) return;
    setState(() {
      _region = region;
      _province = province;
      _city = city;
      _district = district;
    });
  }

  Future<void> _detect() async {
    final l = context.locale;
    setState(() => _busy = true);
    final result = await _service.detectAndSave();
    if (!mounted) return;
    setState(() => _busy = false);

    switch (result) {
      case RegionDetectResult.saved:
        _toast(ToastType.success, l.regionSaved);
        await _load();
      case RegionDetectResult.permissionDenied:
        _toast(ToastType.warning, l.regionPermissionDenied);
        await Geolocator.openAppSettings();
      case RegionDetectResult.serviceOff:
        _toast(ToastType.warning, l.regionServiceOff);
        await Geolocator.openLocationSettings();
      case RegionDetectResult.notFound:
      case RegionDetectResult.failed:
        _toast(ToastType.error, l.regionDetectFailed);
    }
  }

  Future<void> _saveManual() async {
    if (_province == null || _city == null || _district == null) {
      _toast(ToastType.warning, context.locale.regionFillCityDistrict);
      return;
    }
    setState(() => _busy = true);
    await _service.save(
      UserRegion.fromWilayah([_province!, _city!, _district!], 'manual'),
    );
    if (!mounted) return;
    setState(() => _busy = false);
    _toast(ToastType.success, context.locale.regionSaved);
    await _load();
  }

  void _toast(ToastType type, String message) {
    sl<ToastInfo>().showToast(type: type, message: message);
  }

  /// Daftar pilihan dengan kolom cari (bottom sheet).
  Future<Wilayah?> _pick(String title, Future<List<Wilayah>> items) async {
    final list = await items;
    if (!mounted) return null;
    return showModalBottomSheet<Wilayah>(
      context: context,
      isScrollControlled: true,
      builder: (context) => _WilayahPicker(title: title, items: list),
    );
  }

  Widget _selector({
    required String label,
    required Wilayah? value,
    required VoidCallback? onTap,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      enabled: onTap != null,
      title: Text(label, style: const TextStyle(fontSize: 12)),
      subtitle: Text(
        value?.name ?? '-',
        style: const TextStyle(fontSize: 16, color: Colors.black87),
      ),
      trailing: const Icon(Icons.arrow_drop_down),
      onTap: onTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.locale;
    final repo = _service.wilayah;

    return Scaffold(
      appBar: AppBarWidget.defaultAppBar(context: context, title: l.region),
      body: ListView(
        padding: EdgeInsets.symmetric(
          horizontal: SizeConfig.horizontalPadding,
          vertical: 12,
        ),
        children: [
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.place_outlined),
            title: Text(_region == null ? '…' : _region!.label),
            subtitle: Text(l.regionCaption),
          ),
          const SizedBox(height: 8),
          FilledButton.icon(
            onPressed: _busy ? null : _detect,
            icon: _busy
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.my_location),
            label: Text(l.regionDetect),
          ),
          const SizedBox(height: 24),
          Text(
            l.regionManualTitle,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          _selector(
            label: l.regionProvince,
            value: _province,
            onTap: () async {
              final picked = await _pick(l.regionProvince, repo.provinces());
              if (picked == null) return;
              setState(() {
                _province = picked;
                _city = null;
                _district = null;
              });
            },
          ),
          _selector(
            label: l.regionCity,
            value: _city,
            onTap: _province == null
                ? null
                : () async {
                    final picked = await _pick(
                        l.regionCity, repo.cities(_province!.code));
                    if (picked == null) return;
                    setState(() {
                      _city = picked;
                      _district = null;
                    });
                  },
          ),
          _selector(
            label: l.regionDistrict,
            value: _district,
            onTap: _city == null
                ? null
                : () async {
                    final picked = await _pick(
                        l.regionDistrict, repo.districts(_city!.code));
                    if (picked == null) return;
                    setState(() => _district = picked);
                  },
          ),
          const SizedBox(height: 12),
          OutlinedButton(
            onPressed: _busy ? null : _saveManual,
            child: Text(l.save),
          ),
          const SizedBox(height: 16),
          Text(
            l.regionPrivacy,
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

class _WilayahPicker extends StatefulWidget {
  final String title;
  final List<Wilayah> items;

  const _WilayahPicker({required this.title, required this.items});

  @override
  State<_WilayahPicker> createState() => _WilayahPickerState();
}

class _WilayahPickerState extends State<_WilayahPicker> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final q = _query.toLowerCase();
    final items = widget.items
        .where((w) => q.isEmpty || w.name.toLowerCase().contains(q))
        .toList();
    return SafeArea(
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.8,
        child: Padding(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            top: 16,
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Column(
            children: [
              Text(
                widget.title,
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              TextField(
                autofocus: true,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
                onChanged: (v) => setState(() => _query = v),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: ListView.builder(
                  itemCount: items.length,
                  itemBuilder: (context, i) => ListTile(
                    title: Text(items[i].name),
                    onTap: () => Navigator.pop(context, items[i]),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
