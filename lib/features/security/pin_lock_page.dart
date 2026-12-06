import 'package:flutter/material.dart';

import '../../core/security/pin_service.dart';
import '../../service_locator.dart';
import '../../shared/extensions/context_parsing.dart';

const _accent = Color(0xFF0F766E);

/// Layar isian PIN 6 digit dengan papan angka.
///
/// [mode] unlock: minta PIN untuk membuka aplikasi.
/// [mode] create: buat PIN baru (diketik dua kali).
enum PinMode { unlock, create }

class PinLockPage extends StatefulWidget {
  final PinMode mode;

  /// Dipanggil bila user memilih "Lupa PIN" atau salah terlalu sering.
  final Future<void> Function()? onForgot;

  const PinLockPage({
    super.key,
    this.mode = PinMode.unlock,
    this.onForgot,
  });

  @override
  State<PinLockPage> createState() => _PinLockPageState();
}

class _PinLockPageState extends State<PinLockPage> {
  final _service = sl<PinService>();
  String _input = '';
  String? _first;
  String? _error;
  bool _busy = false;

  String get _title {
    final locale = context.locale;
    if (widget.mode == PinMode.unlock) return locale.enterPin;
    return _first == null ? locale.createPin : locale.confirmPin;
  }

  Future<void> _onDigit(String digit) async {
    if (_busy || _input.length >= 6) return;
    setState(() {
      _input += digit;
      _error = null;
    });
    if (_input.length == 6) {
      await _submit();
    }
  }

  void _onDelete() {
    if (_input.isEmpty) return;
    setState(() => _input = _input.substring(0, _input.length - 1));
  }

  Future<void> _submit() async {
    final locale = context.locale;
    setState(() => _busy = true);
    try {
      if (widget.mode == PinMode.create) {
        if (_first == null) {
          setState(() {
            _first = _input;
            _input = '';
          });
          return;
        }
        if (_first != _input) {
          setState(() {
            _first = null;
            _input = '';
            _error = locale.pinMismatch;
          });
          return;
        }
        await _service.setPin(_input);
        if (mounted) Navigator.of(context).pop(true);
        return;
      }

      final ok = await _service.verify(_input);
      if (ok) {
        if (mounted) Navigator.of(context).pop(true);
        return;
      }
      if (_service.failedAttempts >= PinService.maxAttempts) {
        await widget.onForgot?.call();
        return;
      }
      setState(() {
        _input = '';
        _error =
            '${locale.wrongPin} (${PinService.maxAttempts - _service.failedAttempts}x)';
      });
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final locale = context.locale;

    return PopScope(
      canPop: widget.mode == PinMode.create,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            children: [
              const Spacer(),
              const Icon(Icons.lock_outline, size: 48, color: _accent),
              const SizedBox(height: 16),
              Text(
                _title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(6, (index) {
                  final filled = index < _input.length;
                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 8),
                    width: 14,
                    height: 14,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: filled ? _accent : Colors.transparent,
                      border: Border.all(color: _accent, width: 2),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 20,
                child: _error == null
                    ? null
                    : Text(
                        _error!,
                        style: const TextStyle(color: Color(0xFF991B1B)),
                      ),
              ),
              const Spacer(),
              _keypad(),
              const SizedBox(height: 8),
              if (widget.mode == PinMode.unlock && widget.onForgot != null)
                TextButton(
                  onPressed: _busy ? null : () => widget.onForgot!.call(),
                  child: Text(locale.forgotPin),
                ),
              if (widget.mode == PinMode.create)
                TextButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  child: Text(locale.cancel),
                ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _keypad() {
    Widget key(String label, {VoidCallback? onTap, IconData? icon}) {
      return Expanded(
        child: AspectRatio(
          aspectRatio: 1.6,
          child: InkWell(
            borderRadius: BorderRadius.circular(40),
            onTap: onTap,
            child: Center(
              child: icon != null
                  ? Icon(icon, size: 26)
                  : Text(
                      label,
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
            ),
          ),
        ),
      );
    }

    Widget row(List<String> digits) {
      return Row(
        children: digits.map((digit) {
          return key(digit, onTap: () => _onDigit(digit));
        }).toList(),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        children: [
          row(['1', '2', '3']),
          row(['4', '5', '6']),
          row(['7', '8', '9']),
          Row(
            children: [
              const Expanded(child: SizedBox()),
              key('0', onTap: () => _onDigit('0')),
              key('', icon: Icons.backspace_outlined, onTap: _onDelete),
            ],
          ),
        ],
      ),
    );
  }
}
