import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../../../core/constants/app_colors.dart';
import '../../../../../../core/theme/app_text_styles.dart';
import '../../../../../../core/widgets/app_button.dart';
import '../../../../../../routing/route_names.dart';

class MyClinicScreen extends StatelessWidget {
  const MyClinicScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 10),
              Text(
                'My Clinic',
                textAlign: TextAlign.center,
                style: AppTextStyles.display.copyWith(
                  color: AppColors.deepTeal,
                  fontSize: 30,
                ),
              ),
              const SizedBox(height: 42),
              Container(
                width: 260,
                height: 210,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: const Color(0xFFB7E3F0),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Container(
                  width: 98,
                  height: 98,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(
                    Icons.local_hospital_outlined,
                    size: 64,
                    color: AppColors.deepTeal,
                  ),
                ),
              ),
              const SizedBox(height: 28),
              Text(
                'Add your clinic address, its features, and working hours.',
                textAlign: TextAlign.center,
                style: AppTextStyles.body.copyWith(
                  color: const Color(0xFF5D6470),
                  fontSize: 16,
                ),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: AppButton(
                  label: '+Add',
                  onPressed: () => context.push(RouteNames.clinicInfo),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
