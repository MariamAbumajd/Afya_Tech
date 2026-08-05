import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../constants/app_radius.dart';
import '../constants/app_spacing.dart';

/// Reusable card with consistent shadow and radius.
class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;

  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppSpacing.md),
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: padding,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(AppRadius.card),
          boxShadow: [AppShadows.card],
        ),
        child: child,
      ),
    );
  }
}
