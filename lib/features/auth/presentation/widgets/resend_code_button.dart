import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/gen/app_localizations.dart';

/// Resend-code action with a 60-second cooldown between sends.
class ResendCodeButton extends StatefulWidget {
  const ResendCodeButton({super.key, required this.onResend});

  /// Returns true when a new code was actually sent.
  final Future<bool> Function() onResend;

  @override
  State<ResendCodeButton> createState() => _ResendCodeButtonState();
}

class _ResendCodeButtonState extends State<ResendCodeButton> {
  static const int _cooldownSeconds = 60;

  Timer? _timer;
  int _secondsLeft = _cooldownSeconds;

  @override
  void initState() {
    super.initState();
    _startCooldown();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startCooldown() {
    _timer?.cancel();
    setState(() => _secondsLeft = _cooldownSeconds);
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      setState(() {
        _secondsLeft--;
        if (_secondsLeft <= 0) timer.cancel();
      });
    });
  }

  Future<void> _resend() async {
    final sent = await widget.onResend();
    if (sent && mounted) _startCooldown();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final coolingDown = _secondsLeft > 0;
    return TextButton(
      onPressed: coolingDown ? null : _resend,
      child: Text(coolingDown ? l10n.resendIn(_secondsLeft) : l10n.resendCode),
    );
  }
}
