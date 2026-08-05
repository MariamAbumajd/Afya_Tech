import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_radius.dart';
import '../theme/app_text_styles.dart';

enum AppButtonVariant { primary, secondary, text }

/// Reusable button widget based on design tokens.
class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final bool isLoading;

  const AppButton({
    super.key,
    required this.label,
    this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    Color bg;
    Color fg;
    
    switch (variant) {
      case AppButtonVariant.primary:
        bg = AppColors.deepTeal;
        fg = Colors.white;
        break;
      case AppButtonVariant.secondary:
        bg = AppColors.pastelBlue;
        fg = AppColors.deepTeal;
        break;
      case AppButtonVariant.text:
        bg = Colors.transparent;
        fg = AppColors.deepTeal;
        break;
    }

    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: bg,
        foregroundColor: fg,
        elevation: variant == AppButtonVariant.text ? 0 : null,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.button),
        ),
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
      ),
      onPressed: isLoading ? null : onPressed,
      child: isLoading 
        ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
        : Text(label, style: AppTextStyles.buttonText.copyWith(color: fg)),
    );
  }
}
