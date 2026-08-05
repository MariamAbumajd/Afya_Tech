import 'package:flutter/material.dart';
import '../theme/app_text_styles.dart';
import '../constants/app_spacing.dart';

/// A title for sections.
class SectionTitle extends StatelessWidget {
  final String title;

  const SectionTitle(this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Text(title, style: AppTextStyles.title),
    );
  }
}
