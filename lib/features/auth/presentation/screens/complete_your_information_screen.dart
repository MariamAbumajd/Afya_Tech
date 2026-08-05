import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../routing/route_names.dart';

class CompleteYourInformationScreen extends StatefulWidget {
  const CompleteYourInformationScreen({super.key});

  @override
  State<CompleteYourInformationScreen> createState() =>
      _CompleteYourInformationScreenState();
}

class _CompleteYourInformationScreenState
    extends State<CompleteYourInformationScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 22),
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
                  Text(
                    'Complete Your Information',
                    style: AppTextStyles.headline.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 8),
                    _buildSectionLabel('Job Title'),
                    _buildSelectionRow(title: 'job title', icon: Icons.person),
                    const SizedBox(height: 18),
                    _buildSectionLabel('Services Provided by the Doctor'),
                    _buildSelectionRow(
                      title: 'Choose your service',
                      icon: Icons.health_and_safety,
                    ),
                    const SizedBox(height: 18),
                    _buildSectionLabel('About the Doctor'),
                    _buildSelectionRow(
                      title: 'Write information about yourself',
                      icon: Icons.person_pin_circle_outlined,
                      isExpanded: true,
                    ),
                    const SizedBox(height: 18),
                    _buildSectionLabel('Academic Qualifications'),
                    _buildSelectionRow(
                      title: 'List your academic qualifications',
                      icon: Icons.menu_book_outlined,
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: AppButton(
                        label: 'Next',
                        onPressed: () => context.go(RouteNames.myClinic),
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

  Widget _buildSectionLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        text,
        style: AppTextStyles.body.copyWith(
          color: AppColors.deepTeal,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildSelectionRow({
    required String title,
    required IconData icon,
    bool isExpanded = false,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.deepTeal, width: 1.5),
      ),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: const Color(0xFFE7F6F7),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: AppColors.deepTeal, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: AppTextStyles.body.copyWith(
                color: isExpanded
                    ? const Color(0xFF9AA0A8)
                    : const Color(0xFF646A73),
              ),
            ),
          ),
          const Icon(
            Icons.keyboard_arrow_down_rounded,
            color: AppColors.deepTeal,
          ),
        ],
      ),
    );
  }
}
