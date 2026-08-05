import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../constants/app_radius.dart';
import '../constants/app_spacing.dart';

enum AppStatus { waiting, completed, paid, unpaid, priority }

/// Single source of truth for status colors.
class StatusChip extends StatelessWidget {
  final AppStatus status;
  final String label;

  const StatusChip({
    super.key,
    required this.status,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    Color bg;
    Color fg;

    switch (status) {
      case AppStatus.waiting:
        bg = AppColors.pastelBlue;
        fg = AppColors.deepTeal;
        break;
      case AppStatus.completed:
      case AppStatus.paid:
        bg = AppColors.pastelGreen;
        fg = AppColors.success;
        break;
      case AppStatus.unpaid:
      case AppStatus.priority:
        bg = AppColors.pastelPink;
        fg = AppColors.danger;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: AppSpacing.xxs),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppRadius.chip),
      ),
      child: Text(label, style: AppTextStyles.caption.copyWith(color: fg, fontWeight: FontWeight.w600)),
    );
  }
}
