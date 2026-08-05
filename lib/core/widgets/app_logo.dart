import 'package:flutter/material.dart';

class AppLogo extends StatelessWidget {
  final double size;
  final Color? backgroundColor;
  final EdgeInsetsGeometry? padding;
  final BoxShadow? shadow;

  const AppLogo({
    super.key,
    this.size = 88,
    this.backgroundColor,
    this.padding,
    this.shadow,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: backgroundColor ?? Colors.white,
        shape: BoxShape.circle,
        boxShadow: shadow == null ? null : [shadow!],
      ),
      padding: padding ?? const EdgeInsets.all(10),
      child: Image.asset(
        'assets/ui/logo.png',
        fit: BoxFit.contain,
        filterQuality: FilterQuality.high,
      ),
    );
  }
}
