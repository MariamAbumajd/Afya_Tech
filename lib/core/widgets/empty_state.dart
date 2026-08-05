import 'package:flutter/material.dart';
import '../theme/app_text_styles.dart';
import '../constants/app_spacing.dart';

/// Reusable empty state view.
class EmptyState extends StatelessWidget {
  final String message;
  final Widget? icon;
  final Widget? cta;

  const EmptyState({
    super.key,
    required this.message,
    this.icon,
    this.cta,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ?icon,
          if (icon != null) const SizedBox(height: AppSpacing.md),
          Text(message, style: AppTextStyles.subtitle, textAlign: TextAlign.center),
          if (cta != null) const SizedBox(height: AppSpacing.md),
          ?cta,
        ],
      ),
    );
  }
}
