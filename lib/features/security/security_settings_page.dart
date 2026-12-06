import 'package:flutter/material.dart';

import '../../core/security/pin_service.dart';
import '../../service_locator.dart';
import '../../shared/configs/size_config.dart';
import '../../shared/extensions/context_parsing.dart';
import '../../shared/widgets/app_bars/app_bar_widget.dart';
import 'pin_lock_page.dart';

/// Akun & keamanan: PIN aplikasi dan info perangkat aktif.
class SecuritySettingsPage extends StatefulWidget {
  const SecuritySettingsPage({super.key});

  @override
  State<SecuritySettingsPage> createState() => _SecuritySettingsPageState();
}

class _SecuritySettingsPageState extends State<SecuritySettingsPage> {
  final _pin = sl<PinService>();

  Future<void> _onToggle(bool value) async {
    if (value) {
      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => const PinLockPage(mode: PinMode.create),
        ),
      );
    } else {
      // matikan PIN: minta PIN lama dulu
      final ok = await Navigator.of(context).push<bool?>(
        MaterialPageRoute(
          builder: (_) => PinLockPage(
            mode: PinMode.unlock,
            onForgot: () async => Navigator.of(context).pop(false),
          ),
        ),
      );
      if (ok == true) {
        await _pin.clear();
      }
    }
    if (mounted) setState(() {});
  }

  Future<void> _onChange() async {
    final ok = await Navigator.of(context).push<bool?>(
      MaterialPageRoute(
        builder: (_) => PinLockPage(
          mode: PinMode.unlock,
          onForgot: () async => Navigator.of(context).pop(false),
        ),
      ),
    );
    if (ok != true || !mounted) return;
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => const PinLockPage(mode: PinMode.create),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final locale = context.locale;

    return Scaffold(
      appBar: AppBarWidget.defaultAppBar(
        context: context,
        title: locale.accountSecurity,
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(
          horizontal: SizeConfig.horizontalPadding,
          vertical: 12,
        ),
        children: [
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(locale.appPin),
            subtitle: Text(locale.appPinCaption),
            value: _pin.isEnabled,
            onChanged: _onToggle,
          ),
          if (_pin.isEnabled)
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(locale.changePin),
              trailing: const Icon(Icons.chevron_right),
              onTap: _onChange,
            ),
          const Divider(),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.phone_android),
            title: Text(locale.activeDevice),
            subtitle: Text(locale.activeDeviceCaption),
          ),
        ],
      ),
    );
  }
}
