import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/l10n/gen/app_localizations.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/otp_input.dart';
import '../../../../core/widgets/primary_button.dart';
import '../cubit/auth_cubit.dart';
import '../validators.dart';
import '../widgets/auth_scaffold.dart';
import '../widgets/resend_code_button.dart';

class ResetPasswordPage extends StatefulWidget {
  const ResetPasswordPage({super.key, required this.email});

  final String email;

  @override
  State<ResetPasswordPage> createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends State<ResetPasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  String _code = '';
  bool _showCodeError = false;

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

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
    if (!_formKey.currentState!.validate()) return;
    setState(() => _showCodeError = false);
    final done = await context.read<AuthCubit>().resetPassword(
      email: widget.email,
      code: _code,
      newPassword: _passwordController.text,
    );
    if (!mounted || !done) return;
    context.go(AppRoutes.signIn);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AuthScaffold(
      title: l10n.resetTitle,
      subtitle: l10n.resetSubtitle(widget.email),
      showBack: true,
      child: Form(
        key: _formKey,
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
            const SizedBox(height: 20),
            AppTextField(
              controller: _passwordController,
              label: l10n.newPassword,
              hint: l10n.passwordHint,
              icon: Icons.lock_outline,
              isPassword: true,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.newPassword],
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return l10n.passwordRequired;
                }
                if (!AuthValidators.isValidPassword(value)) {
                  return l10n.passwordTooShort;
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            AppTextField(
              controller: _confirmController,
              label: l10n.confirmPassword,
              hint: l10n.passwordHint,
              icon: Icons.lock_outline,
              isPassword: true,
              textInputAction: TextInputAction.done,
              onFieldSubmitted: (_) => _submit(),
              validator: (value) => value != _passwordController.text
                  ? l10n.passwordsDoNotMatch
                  : null,
            ),
            const SizedBox(height: 24),
            BlocBuilder<AuthCubit, AuthState>(
              buildWhen: (previous, current) =>
                  previous.isSubmitting != current.isSubmitting,
              builder: (context, state) {
                return PrimaryButton(
                  label: l10n.resetPassword,
                  isLoading: state.isSubmitting,
                  onPressed: _submit,
                );
              },
            ),
            const SizedBox(height: 12),
            Center(
              child: ResendCodeButton(
                onResend: () => context.read<AuthCubit>().requestPasswordReset(
                  email: widget.email,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
