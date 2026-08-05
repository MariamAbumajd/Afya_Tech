import 'package:flutter/material.dart';
import 'app_card.dart';
import '../theme/app_text_styles.dart';
import '../constants/app_spacing.dart';

/// Card showing an icon, number, and label.
class StatCard extends StatelessWidget {
  final Widget icon;
  final String number;
  final String label;

  const StatCard({
    super.key,
    required this.icon,
    required this.number,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          icon,
          const SizedBox(height: AppSpacing.sm),
          Text(number, style: AppTextStyles.title),
          const SizedBox(height: AppSpacing.xxs),
          Text(label, style: AppTextStyles.caption, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
