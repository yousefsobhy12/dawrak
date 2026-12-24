import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/l10n/gen/app_localizations.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/widgets/otp_input.dart';
import '../../../../core/widgets/primary_button.dart';
import '../cubit/auth_cubit.dart';
import '../validators.dart';
import '../widgets/auth_scaffold.dart';
import '../widgets/resend_code_button.dart';

class VerifyOtpPage extends StatefulWidget {
  const VerifyOtpPage({super.key, required this.email});

  final String email;

  @override
  State<VerifyOtpPage> createState() => _VerifyOtpPageState();
}

class _VerifyOtpPageState extends State<VerifyOtpPage> {
  String _code = '';
  bool _showCodeError = false;

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context);
    if (!AuthValidators.isValidCode(_code)) {
      setState(() => _showCodeError = true);
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(_code.isEmpty ? l10n.codeRequired : l10n.codeInvalid),
          ),
        );
      return;
    }
    setState(() => _showCodeError = false);
    final verified = await context.read<AuthCubit>().verifySignUpOtp(
      email: widget.email,
      code: _code,
    );
    if (!mounted || !verified) return;
    // With a session the guard enters the app; without one, sign in.
    if (!context.read<AuthCubit>().state.canEnterApp) {
      context.go(AppRoutes.signIn);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AuthScaffold(
      title: l10n.verifyTitle,
      subtitle: l10n.verifySubtitle(widget.email),
      showBack: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          OtpInput(
            hasError: _showCodeError,
            onChanged: (code) {
              _code = code;
              if (_showCodeError && AuthValidators.isValidCode(code)) {
                setState(() => _showCodeError = false);
              }
            },
          ),
          const SizedBox(height: 28),
          BlocBuilder<AuthCubit, AuthState>(
            buildWhen: (previous, current) =>
                previous.isSubmitting != current.isSubmitting,
            builder: (context, state) {
              return PrimaryButton(
                label: l10n.verify,
                isLoading: state.isSubmitting,
                onPressed: _submit,
              );
            },
          ),
          const SizedBox(height: 12),
          Center(
            child: ResendCodeButton(
              onResend: () => context.read<AuthCubit>().resendSignUpOtp(
                email: widget.email,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
