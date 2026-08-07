import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:pinput/pinput.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../routing/route_names.dart';

class OtpVerificationScreen extends StatefulWidget {
  const OtpVerificationScreen({super.key});

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  bool _isLoading = false;
  String _otp = '';
  Timer? _timer;
  int _countdown = 60;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    setState(() => _countdown = 60);
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_countdown == 0) {
        timer.cancel();
      } else {
        setState(() => _countdown--);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _verifyOtp() async {
    if (_otp.length != 4) return;
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      setState(() => _isLoading = false);
      if (context.mounted) {
        context.push(RouteNames.completeInfo);
      }
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      body: SafeArea(
        child: AbsorbPointer(
          absorbing: _isLoading,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 72),
              Text(
                'It will be sent...',
                style: AppTextStyles.title.copyWith(
                  color: const Color(0xFF6B7280),
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 22),
              Container(
                height: 220,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: const Color(0xFF8FCDD9),
                  borderRadius: BorderRadius.circular(28),
                ),
                child: Text(
                  'OTP',
                  style: AppTextStyles.display.copyWith(
                    color: Colors.white,
                    fontSize: 86,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1,
                  ),
                ),
              ),
              const SizedBox(height: 34),
              Pinput(
                length: 4,
                onChanged: (val) => setState(() => _otp = val),
                onCompleted: (_) => _verifyOtp(),
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                autofillHints: const [AutofillHints.oneTimeCode],
                enabled: !_isLoading,
                separatorBuilder: (index) => const SizedBox(width: 12),
                defaultPinTheme: PinTheme(
                  width: 42,
                  height: 42,
                  textStyle: AppTextStyles.title,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.white,
                    border: Border.all(color: const Color(0xFFD4D8DE)),
                  ),
                ),
                focusedPinTheme: PinTheme(
                  width: 42,
                  height: 42,
                  textStyle: AppTextStyles.title,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.white,
                    border: Border.all(color: AppColors.deepTeal, width: 2),
                  ),
                ),
              ),
              const SizedBox(height: 28),
              Align(
                alignment: Alignment.center,
                child: TextButton(
                  onPressed: _countdown == 0 ? _startTimer : null,
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.deepTeal,
                    padding: EdgeInsets.zero,
                  ),
                  child: Text(
                    _countdown == 0 ? 'Resend' : 'Resend in ${_countdown}s',
                    style: AppTextStyles.title.copyWith(
                      color: _countdown == 0 ? AppColors.deepTeal : Colors.grey,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: AppButton(
                  label: 'Submit',
                  isLoading: _isLoading,
                  onPressed: (_otp.length == 4 && !_isLoading) ? _verifyOtp : null,
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
        ),
      ),
    );
  }
}
