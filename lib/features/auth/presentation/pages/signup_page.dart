import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_routes.dart';
import '../../../../core/constants/app_strings.dart';
import '../../widgets/app_logo.dart';
import '../../widgets/auth_divider.dart';
import '../../widgets/google_sign_in_button.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _formKey          = GlobalKey<FormState>();
  final _fullNameCtr      = TextEditingController();
  final _emailCtr         = TextEditingController();
  final _facilityNameCtr  = TextEditingController();
  final _passwordCtr      = TextEditingController();
  final _confirmPassCtr   = TextEditingController();
  bool _obscurePassword        = true;
  bool _obscureConfirmPassword = true;
  bool _isLoading              = false;
  String? _errorMessage;

  @override
  void dispose() {
    _fullNameCtr.dispose();
    _emailCtr.dispose();
    _facilityNameCtr.dispose();
    _passwordCtr.dispose();
    _confirmPassCtr.dispose();
    super.dispose();
  }

  Future<void> _onSignUp() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() { _isLoading = true; _errorMessage = null; });

    try {
      // TODO: wire to AuthBloc
      await Future.delayed(const Duration(seconds: 1));
      if (mounted) {
        context.push(AppRoutes.otpPath(_emailCtr.text.trim()));
      }
    } catch (_) {
      setState(() => _errorMessage = AppStrings.unknownError);
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const BackButton(),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.pagePaddingH,
          ),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AppLogo(),
                const SizedBox(height: AppDimensions.spaceLg),
                Text(
                  AppStrings.createAccount,
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AppDimensions.spaceXs),
                Text(
                  AppStrings.joinForgeSavannah,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: AppDimensions.spaceXl),

                if (_errorMessage != null) ...[
                  _SignupErrorBanner(message: _errorMessage!),
                  const SizedBox(height: AppDimensions.spaceMd),
                ],

                TextFormField(
                  controller: _fullNameCtr,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    labelText: AppStrings.fullName,
                    prefixIcon: Icon(Icons.badge_outlined),
                  ),
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? AppStrings.fieldRequired : null,
                ),
                const SizedBox(height: AppDimensions.spaceMd),

                TextFormField(
                  controller: _emailCtr,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    labelText: AppStrings.emailAddress,
                    prefixIcon: Icon(Icons.email_outlined),
                  ),
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) return AppStrings.fieldRequired;
                    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
                    return emailRegex.hasMatch(v.trim()) ? null : AppStrings.invalidEmail;
                  },
                ),
                const SizedBox(height: AppDimensions.spaceMd),

                TextFormField(
                  controller: _facilityNameCtr,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    labelText: AppStrings.facilityName,
                    prefixIcon: Icon(Icons.local_hospital_outlined),
                  ),
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? AppStrings.fieldRequired : null,
                ),
                const SizedBox(height: AppDimensions.spaceMd),

                TextFormField(
                  controller: _passwordCtr,
                  obscureText: _obscurePassword,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                    labelText: AppStrings.password,
                    prefixIcon: const Icon(Icons.lock_outline),
                    suffixIcon: IconButton(
                      icon: Icon(_obscurePassword
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined),
                      onPressed: () =>
                          setState(() => _obscurePassword = !_obscurePassword),
                    ),
                  ),
                  validator: (v) {
                    if (v == null || v.isEmpty) return AppStrings.fieldRequired;
                    return v.length < 8 ? AppStrings.passwordTooShort : null;
                  },
                ),
                const SizedBox(height: AppDimensions.spaceMd),

                TextFormField(
                  controller: _confirmPassCtr,
                  obscureText: _obscureConfirmPassword,
                  textInputAction: TextInputAction.done,
                  onFieldSubmitted: (_) => _onSignUp(),
                  decoration: InputDecoration(
                    labelText: AppStrings.confirmPassword,
                    prefixIcon: const Icon(Icons.lock_outline),
                    suffixIcon: IconButton(
                      icon: Icon(_obscureConfirmPassword
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined),
                      onPressed: () => setState(() =>
                          _obscureConfirmPassword = !_obscureConfirmPassword),
                    ),
                  ),
                  validator: (v) {
                    if (v == null || v.isEmpty) return AppStrings.fieldRequired;
                    return v != _passwordCtr.text
                        ? AppStrings.passwordsDoNotMatch
                        : null;
                  },
                ),
                const SizedBox(height: AppDimensions.spaceXl),

                FilledButton(
                  onPressed: _isLoading ? null : _onSignUp,
                  child: _isLoading
                      ? const SizedBox(
                          height: 20, width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                          ),
                        )
                      : const Text(AppStrings.signUp),
                ),
                const SizedBox(height: AppDimensions.spaceLg),
                const AuthDivider(),
                const SizedBox(height: AppDimensions.spaceLg),
                const GoogleSignInButton(),
                const SizedBox(height: AppDimensions.spaceXl),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(AppStrings.alreadyHaveAccount,
                        style: theme.textTheme.bodyMedium),
                    TextButton(
                      onPressed: () => context.pop(),
                      child: const Text(AppStrings.signIn),
                    ),
                  ],
                ),
                const SizedBox(height: AppDimensions.spaceMd),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SignupErrorBanner extends StatelessWidget {
  const _SignupErrorBanner({required this.message});
  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.spaceMd,
        vertical: AppDimensions.spaceSm + AppDimensions.spaceXs,
      ),
      decoration: BoxDecoration(
        color: AppColors.dangerLight,
        borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
        border: Border.all(color: AppColors.danger.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          const Icon(Icons.error_outline, color: AppColors.danger, size: AppDimensions.iconMd),
          const SizedBox(width: AppDimensions.spaceSm),
          Expanded(
            child: Text(
              message,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.danger, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}
