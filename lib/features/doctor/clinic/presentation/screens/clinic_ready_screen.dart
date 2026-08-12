import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../../../core/constants/app_colors.dart';
import '../../../../../../core/theme/app_text_styles.dart';
import '../../../../../../core/widgets/app_button.dart';
import '../../../../../../routing/route_names.dart';

class ClinicReadyScreen extends StatefulWidget {
  const ClinicReadyScreen({super.key});

  @override
  State<ClinicReadyScreen> createState() => _ClinicReadyScreenState();
}

class _ClinicReadyScreenState extends State<ClinicReadyScreen> {
  bool _isNavigating = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 20),
              Container(
                width: double.infinity,
                height: 240,
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F4F2),
                  borderRadius: BorderRadius.circular(28),
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Positioned(
                      top: 36,
                      child: Container(
                        width: 220,
                        height: 120,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(120),
                          border: Border.all(
                            color: const Color(0xFF6BC2CF),
                            width: 2,
                          ),
                        ),
                      ),
                    ),
                    Container(
                      width: 108,
                      height: 108,
                      decoration: const BoxDecoration(
                        color: AppColors.deepTeal,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check_rounded,
                        size: 64,
                        color: Colors.white,
                      ),
                    ),
                    Positioned(
                      top: 36,
                      left: 26,
                      child: Icon(
                        Icons.star_rounded,
                        color: AppColors.deepTeal,
                        size: 22,
                      ),
                    ),
                    Positioned(
                      top: 16,
                      right: 44,
                      child: Icon(
                        Icons.star_rounded,
                        color: AppColors.deepTeal,
                        size: 22,
                      ),
                    ),
                    Positioned(
                      bottom: 24,
                      right: 58,
                      child: Icon(
                        Icons.star_rounded,
                        color: Colors.orange,
                        size: 22,
                      ),
                    ),
                    Positioned(
                      bottom: 56,
                      left: 46,
                      child: Icon(
                        Icons.star_rounded,
                        color: Colors.orange,
                        size: 18,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Text(
                'Your Clinic Is Ready!',
                style: AppTextStyles.headline.copyWith(
                  color: const Color(0xFF1F2937),
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'You can now start managing appointments and welcoming your patients.',
                textAlign: TextAlign.center,
                style: AppTextStyles.body.copyWith(
                  color: const Color(0xFF6B7280),
                ),
              ),
              const SizedBox(height: 24),
              _checkTile('Clinic Added'),
              const SizedBox(height: 12),
              _checkTile('Work Schedule Set Up'),
              const SizedBox(height: 12),
              _checkTile('Booking Settings Saved'),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: AppButton(
                  label: 'Go to Dashboard',
                  onPressed: () {
                    if (!_isNavigating) {
                      setState(() => _isNavigating = true);
                      context.go(RouteNames.home);
                    }
                  },
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _checkTile(String title) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A000000),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: const BoxDecoration(
              color: AppColors.success,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.check_rounded,
              size: 18,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 12),
          Text(
            title,
            style: AppTextStyles.body.copyWith(
              color: const Color(0xFF1F2937),
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
