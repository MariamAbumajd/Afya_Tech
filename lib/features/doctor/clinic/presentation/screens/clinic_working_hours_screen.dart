import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../../../core/constants/app_colors.dart';
import '../../../../../../core/theme/app_text_styles.dart';
import '../../../../../../core/widgets/app_button.dart';
import '../../../../../../routing/route_names.dart';

class ClinicWorkingHoursScreen extends StatefulWidget {
  const ClinicWorkingHoursScreen({super.key});

  @override
  State<ClinicWorkingHoursScreen> createState() =>
      _ClinicWorkingHoursScreenState();
}

class _ClinicWorkingHoursScreenState extends State<ClinicWorkingHoursScreen> {
  final ValueNotifier<bool> _saturdayEnabled = ValueNotifier(true);
  final ValueNotifier<bool> _sundayEnabled = ValueNotifier(true);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 18),
              color: const Color(0xFF66C6D1),
              child: Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      onPressed: () => context.pop(),
                      icon: const Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: Colors.white,
                      ),
                      iconSize: 18,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Clinic Working Hours',
                        style: AppTextStyles.headline.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        "Select your clinic's working days and hours",
                        style: AppTextStyles.body.copyWith(
                          color: Colors.white.withValues(alpha: 0.9),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(18),
                child: Column(
                  children: [
                    _dayCard(title: 'Saturday', enabled: _saturdayEnabled),
                    const SizedBox(height: 14),
                    _dayCard(title: 'Sunday', enabled: _sundayEnabled),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: AppButton(
                        label: 'Next',
                        onPressed: () =>
                            context.push(RouteNames.bookingSettings),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _dayCard({
    required String title,
    required ValueNotifier<bool> enabled,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A000000),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: AppTextStyles.title.copyWith(
                    color: const Color(0xFF1F2937),
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              ValueListenableBuilder<bool>(
                valueListenable: enabled,
                builder: (context, value, _) {
                  return Switch(
                    value: value,
                    activeThumbColor: AppColors.deepTeal,
                    onChanged: (_) => enabled.value = !enabled.value,
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: const Color(0xFFF4F6F8),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Morning Session',
                        style: AppTextStyles.subtitle.copyWith(
                          color: const Color(0xFF4B5563),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(child: _timePill('09:00 PM')),
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 8),
                            child: Icon(
                              Icons.arrow_right_alt_rounded,
                              color: AppColors.deepTeal,
                            ),
                          ),
                          Expanded(child: _timePill('01:00 PM')),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.delete_outline_rounded),
                  color: AppColors.deepTeal,
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            '+ Add an Evening Session',
            style: TextStyle(
              color: AppColors.deepTeal,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _timePill(String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFC9D8DF)),
      ),
      child: Text(
        value,
        style: AppTextStyles.caption.copyWith(color: const Color(0xFF6B7280)),
      ),
    );
  }
}
