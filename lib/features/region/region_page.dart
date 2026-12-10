import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

import '../../core/region/region_service.dart';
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
  final _province = TextEditingController();
  final _city = TextEditingController();
  final _district = TextEditingController();
  UserRegion? _region;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _province.dispose();
    _city.dispose();
    _district.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final region = await _service.load();
    if (!mounted) return;
    setState(() {
      _region = region;
      _province.text = region.province;
      _city.text = region.city;
      _district.text = region.district;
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
    if (_city.text.trim().isEmpty || _district.text.trim().isEmpty) {
      _toast(ToastType.warning, context.locale.regionFillCityDistrict);
      return;
    }
    setState(() => _busy = true);
    await _service.save(UserRegion(
      province: _province.text,
      city: _city.text,
      district: _district.text,
      source: 'manual',
    ));
    if (!mounted) return;
    setState(() => _busy = false);
    _toast(ToastType.success, context.locale.regionSaved);
    await _load();
  }

  void _toast(ToastType type, String message) {
    sl<ToastInfo>().showToast(type: type, message: message);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.locale;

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
          const SizedBox(height: 8),
          TextField(
            controller: _district,
            decoration: InputDecoration(labelText: l.regionDistrict),
          ),
          TextField(
            controller: _city,
            decoration: InputDecoration(labelText: l.regionCity),
          ),
          TextField(
            controller: _province,
            decoration: InputDecoration(labelText: l.regionProvince),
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
