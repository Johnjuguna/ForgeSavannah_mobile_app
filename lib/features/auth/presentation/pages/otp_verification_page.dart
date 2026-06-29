import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_routes.dart';
import '../../../../core/constants/app_strings.dart';

class OtpVerificationPage extends StatefulWidget {
  const OtpVerificationPage({required this.email, super.key});
  final String email;

  @override
  State<OtpVerificationPage> createState() => _OtpVerificationPageState();
}

class _OtpVerificationPageState extends State<OtpVerificationPage> {
  static const int _otpLength       = 6;
  static const int _resendCooldown  = 60;

  final List<TextEditingController> _controllers =
      List.generate(6, (_) => TextEditingController());
  final List<FocusNode> _focusNodes =
      List.generate(6, (_) => FocusNode());

  bool _isLoading     = false;
  bool _hasError      = false;
  int  _resendSeconds = _resendCooldown;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startResendTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    for (final c in _controllers) c.dispose();
    for (final f in _focusNodes) f.dispose();
    super.dispose();
  }

  void _startResendTimer() {
    _resendSeconds = _resendCooldown;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_resendSeconds == 0) {
        t.cancel();
      } else {
        if (mounted) setState(() => _resendSeconds--);
      }
    });
  }

  String get _otpValue =>
      _controllers.map((c) => c.text).join();

  Future<void> _onVerify() async {
    if (_otpValue.length < _otpLength) return;
    setState(() { _isLoading = true; _hasError = false; });

    try {
      // TODO: wire to AuthBloc OTP verification
      await Future.delayed(const Duration(seconds: 1));
      // Simulate success: navigate home
      if (mounted) context.go(AppRoutes.home);
    } catch (_) {
      if (mounted) setState(() { _hasError = true; _isLoading = false; });
    }
  }

  void _onOtpChanged(int index, String value) {
    if (value.isNotEmpty && index < _otpLength - 1) {
      _focusNodes[index + 1].requestFocus();
    }
    if (value.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }
    if (_otpValue.length == _otpLength) _onVerify();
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: AppDimensions.spaceLg),
              Container(
                width: AppDimensions.avatarLg,
                height: AppDimensions.avatarLg,
                decoration: const BoxDecoration(
                  color: AppColors.infoLight,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.message_outlined,
                  color: AppColors.info,
                  size: AppDimensions.iconXl,
                ),
              ),
              const SizedBox(height: AppDimensions.spaceLg),
              Text(
                AppStrings.otpVerification,
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: AppDimensions.spaceSm),
              Text(
                '${AppStrings.enterOtp}\n${widget.email}',
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: AppDimensions.spaceXxl),

              // OTP input boxes
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(_otpLength, (i) {
                  return SizedBox(
                    width: 46,
                    child: TextFormField(
                      controller: _controllers[i],
                      focusNode: _focusNodes[i],
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                      maxLength: 1,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                      decoration: InputDecoration(
                        counterText: '',
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
                          borderSide: BorderSide(
                            color: _hasError ? AppColors.danger : AppColors.borderLight,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
                          borderSide: BorderSide(
                            color: _hasError ? AppColors.danger : AppColors.lightGreen,
                            width: 2,
                          ),
                        ),
                        filled: true,
                        fillColor: _hasError
                            ? AppColors.dangerLight
                            : AppColors.backgroundGreen,
                      ),
                      onChanged: (v) => _onOtpChanged(i, v),
                    ),
                  );
                }),
              ),

              if (_hasError) ...[
                const SizedBox(height: AppDimensions.spaceSm),
                Text(
                  AppStrings.invalidOtp,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppColors.danger,
                  ),
                ),
              ],

              const SizedBox(height: AppDimensions.spaceXxl),

              FilledButton(
                onPressed: _isLoading ? null : _onVerify,
                child: _isLoading
                    ? const SizedBox(
                        height: 20, width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : const Text(AppStrings.verifyOtp),
              ),
              const SizedBox(height: AppDimensions.spaceLg),

              // Resend
              Center(
                child: _resendSeconds > 0
                    ? Text(
                        '${AppStrings.resendIn} ${_resendSeconds}s',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      )
                    : TextButton(
                        onPressed: () {
                          _startResendTimer();
                          // TODO: trigger resend via AuthBloc
                        },
                        child: const Text(AppStrings.resendCode),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
