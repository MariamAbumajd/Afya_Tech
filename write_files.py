# -*- coding: utf-8 -*-
import os
import io

base = r"C:\Users\EL-YaMaMa\Desktop\Rally\Afya_Tech\lib"
files = {}

files["core/constants/app_colors.dart"] = '''import 'package:flutter/material.dart';

class AppColors {
  AppColors._();
  static const Color skyBlue = Color(0xFF4DBFD8);
  static const Color deepTeal = Color(0xFF0A8E9C);
  static const Color darkTeal = Color(0xFF088F8F);
  static const Color pastelBlue = Color(0xFFC6E4F2);
  static const Color burntOrange = Color(0xFFF4A261);
  static const Color pastelPink = Color(0xFFF3E5E4);
  static const Color pastelGreen = Color(0xFFE9F7EF);
  static const Color screenBg = Color(0xFFF7F8FA);
  
  static const Color success = Color(0xFF2ECC71);
  static const Color danger = Color(0xFFE74C3C);
  static const Color warning = burntOrange;
}
'''

files["core/constants/app_spacing.dart"] = '''class AppSpacing {
  AppSpacing._();
  static const double xxs = 4.0;
  static const double xs = 8.0;
  static const double sm = 12.0;
  static const double md = 16.0;
  static const double lg = 20.0;
  static const double xl = 24.0;
  static const double xxl = 32.0;
  static const double xxxl = 40.0;
  static const double huge = 48.0;
}
'''

files["core/constants/app_radius.dart"] = '''class AppRadius {
  AppRadius._();
  static const double button = 12.0;
  static const double card = 16.0;
  static const double textField = 10.0;
  static const double bottomSheet = 24.0;
  static const double dialog = 20.0;
  static const double chip = 20.0;
  static const double avatar = 999.0;
}
'''

files["core/theme/app_text_styles.dart"] = '''import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTextStyles {
  AppTextStyles._();

  static TextStyle get display => GoogleFonts.cairo(fontSize: 28, fontWeight: FontWeight.w700);
  static TextStyle get headline => GoogleFonts.cairo(fontSize: 22, fontWeight: FontWeight.w700);
  static TextStyle get title => GoogleFonts.cairo(fontSize: 18, fontWeight: FontWeight.w600);
  static TextStyle get subtitle => GoogleFonts.cairo(fontSize: 15, fontWeight: FontWeight.w500);
  static TextStyle get body => GoogleFonts.cairo(fontSize: 14, fontWeight: FontWeight.w400);
  static TextStyle get caption => GoogleFonts.cairo(fontSize: 12, fontWeight: FontWeight.w400);
  static TextStyle get buttonText => GoogleFonts.cairo(fontSize: 15, fontWeight: FontWeight.w600);
}
'''

files["core/theme/app_theme.dart"] = '''import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import 'app_text_styles.dart';
import '../constants/app_radius.dart';
import '../constants/app_spacing.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme {
    return ThemeData(
      scaffoldBackgroundColor: AppColors.screenBg,
      primaryColor: AppColors.deepTeal,
      colorScheme: const ColorScheme.light(
        primary: AppColors.deepTeal,
        secondary: AppColors.skyBlue,
        error: AppColors.danger,
        surface: Colors.white,
      ),
      textTheme: TextTheme(
        displayLarge: AppTextStyles.display,
        headlineLarge: AppTextStyles.headline,
        titleLarge: AppTextStyles.title,
        titleMedium: AppTextStyles.subtitle,
        bodyLarge: AppTextStyles.body,
        bodySmall: AppTextStyles.caption,
        labelLarge: AppTextStyles.buttonText,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: AppColors.deepTeal),
      ),
      useMaterial3: true,
    );
  }
}

class AppShadows {
  static final card = BoxShadow(
    color: Colors.black.withOpacity(0.06),
    blurRadius: 12,
    offset: const Offset(0, 4),
  );
}
'''

files["core/utils/validators.dart"] = '''import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

class Validators {
  static String? email(String? value, BuildContext context) {
    if (value == null || value.isEmpty) return 'Required'; // Ideally use AppLocalizations.of(context)
    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
    if (!emailRegex.hasMatch(value)) return 'Invalid email';
    return null;
  }

  static String? password(String? value, BuildContext context) {
    if (value == null || value.isEmpty) return 'Required';
    if (value.length < 8) return 'Min 8 chars';
    if (!RegExp(r'(?=.*[A-Za-z])(?=.*\d)').hasMatch(value)) return 'Letter and number required';
    return null;
  }

  static String? confirmPassword(String? value, String original, BuildContext context) {
    if (value != original) return 'Passwords do not match';
    return null;
  }

  static String? phone(String? value, BuildContext context) {
    if (value == null || value.isEmpty) return 'Required';
    if (!RegExp(r'^\+?[0-9]{7,15}$').hasMatch(value)) return 'Invalid phone';
    return null;
  }

  static String? name(String? value, BuildContext context) {
    if (value == null || value.isEmpty) return 'Required';
    return null;
  }

  static String? otp(String? value, int length, BuildContext context) {
    if (value == null || value.length != length) return 'Invalid OTP';
    return null;
  }

  static String? required(String? value, String fieldName, BuildContext context) {
    if (value == null || value.isEmpty) return '$fieldName required';
    return null;
  }

  static String? numericPositive(String? value, BuildContext context) {
    if (value == null || value.isEmpty) return 'Required';
    final numVal = num.tryParse(value);
    if (numVal == null || numVal <= 0) return 'Must be > 0';
    return null;
  }
}
'''

files["core/widgets/app_button.dart"] = '''import 'package:flutter/material.dart';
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
'''

files["core/widgets/app_text_field.dart"] = '''import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_radius.dart';
import '../theme/app_text_styles.dart';
import '../constants/app_spacing.dart';

/// Standard text field with label, error, and optional icon.
class AppTextField extends StatelessWidget {
  final String? label;
  final String? hint;
  final Widget? prefixIcon;
  final String? Function(String?)? validator;
  final TextEditingController? controller;
  final void Function(String)? onChanged;
  final bool obscureText;

  const AppTextField({
    super.key,
    this.label,
    this.hint,
    this.prefixIcon,
    this.validator,
    this.controller,
    this.onChanged,
    this.obscureText = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Text(label!, style: AppTextStyles.caption.copyWith(color: AppColors.deepTeal)),
          const SizedBox(height: AppSpacing.xs),
        ],
        TextFormField(
          controller: controller,
          validator: validator,
          onChanged: onChanged,
          obscureText: obscureText,
          style: AppTextStyles.body,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: AppTextStyles.body.copyWith(color: Colors.grey),
            prefixIcon: prefixIcon,
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadius.textField),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadius.textField),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadius.textField),
              borderSide: const BorderSide(color: AppColors.deepTeal),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadius.textField),
              borderSide: const BorderSide(color: AppColors.danger),
            ),
          ),
        ),
      ],
    );
  }
}
'''

files["core/widgets/app_card.dart"] = '''import 'package:flutter/material.dart';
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
'''

files["core/widgets/stat_card.dart"] = '''import 'package:flutter/material.dart';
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
'''

files["core/widgets/app_bottom_nav_bar.dart"] = '''import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class NavItemData {
  final IconData icon;
  final String label;
  const NavItemData({required this.icon, required this.label});
}

/// Reusable bottom navigation bar.
class AppBottomNavBar extends StatelessWidget {
  final List<NavItemData> items;
  final int currentIndex;
  final void Function(int) onTap;

  const AppBottomNavBar({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      selectedItemColor: AppColors.darkTeal,
      unselectedItemColor: Colors.grey,
      type: BottomNavigationBarType.fixed,
      items: items.map((e) => BottomNavigationBarItem(
        icon: Icon(e.icon),
        label: e.label,
      )).toList(),
    );
  }
}
'''

files["core/widgets/gradient_header.dart"] = '''import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../constants/app_spacing.dart';

/// Teal banner header pattern seen across screens.
class GradientHeader extends StatelessWidget {
  final String title;
  final String? subtitle;

  const GradientHeader({
    super.key,
    required this.title,
    this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.deepTeal, AppColors.skyBlue],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: AppTextStyles.headline.copyWith(color: Colors.white)),
            if (subtitle != null) ...[
              const SizedBox(height: AppSpacing.xs),
              Text(subtitle!, style: AppTextStyles.body.copyWith(color: Colors.white70)),
            ]
          ],
        ),
      ),
    );
  }
}
'''

files["core/widgets/status_chip.dart"] = '''import 'package:flutter/material.dart';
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
'''

files["core/widgets/search_field.dart"] = '''import 'package:flutter/material.dart';
import 'app_text_field.dart';

/// Common search input field.
class SearchField extends StatelessWidget {
  final String hint;
  final void Function(String)? onChanged;

  const SearchField({
    super.key,
    required this.hint,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      hint: hint,
      prefixIcon: const Icon(Icons.search),
      onChanged: onChanged,
    );
  }
}
'''

files["core/widgets/empty_state.dart"] = '''import 'package:flutter/material.dart';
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
          if (icon != null) icon!,
          if (icon != null) const SizedBox(height: AppSpacing.md),
          Text(message, style: AppTextStyles.subtitle, textAlign: TextAlign.center),
          if (cta != null) const SizedBox(height: AppSpacing.md),
          if (cta != null) cta!,
        ],
      ),
    );
  }
}
'''

files["core/widgets/loading_indicator.dart"] = '''import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

/// Consistent loading indicator app-wide.
class LoadingIndicator extends StatelessWidget {
  const LoadingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(color: AppColors.deepTeal),
    );
  }
}
'''

files["core/widgets/step_progress_indicator.dart"] = '''import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_spacing.dart';

/// Progress indicator for multi-step flows.
class StepProgressIndicator extends StatelessWidget {
  final int totalSteps;
  final int currentStep;

  const StepProgressIndicator({
    super.key,
    required this.totalSteps,
    required this.currentStep,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(totalSteps, (index) {
        final isActive = index <= currentStep;
        return Expanded(
          child: Container(
            height: 4,
            margin: const EdgeInsets.symmetric(horizontal: AppSpacing.xxs),
            decoration: BoxDecoration(
              color: isActive ? AppColors.deepTeal : Colors.grey.shade300,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        );
      }),
    );
  }
}
'''

files["core/widgets/section_title.dart"] = '''import 'package:flutter/material.dart';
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
'''

files["routing/route_names.dart"] = '''class RouteNames {
  static const String home = '/';
  static const String login = '/login';
}
'''

files["routing/app_router.dart"] = '''import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'route_names.dart';
import '../features/auth/presentation/screens/login_screen.dart';
import '../features/doctor/home/presentation/screens/home_screen.dart';

final appRouter = GoRouter(
  initialLocation: RouteNames.home,
  routes: [
    GoRoute(
      path: RouteNames.home,
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: RouteNames.login,
      builder: (context, state) => const LoginScreen(),
    ),
  ],
);
'''

files["features/auth/presentation/screens/login_screen.dart"] = '''import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../../../core/widgets/section_title.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.appName)),
      body: const Center(child: SectionTitle('Login Placeholder')),
    );
  }
}
'''

files["features/doctor/home/presentation/screens/home_screen.dart"] = '''import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../../../core/widgets/section_title.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../routing/route_names.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.appName)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SectionTitle('Home Placeholder'),
            AppButton(
              label: AppLocalizations.of(context)!.login,
              onPressed: () => context.push(RouteNames.login),
            )
          ],
        ),
      ),
    );
  }
}
'''

files["main.dart"] = '''import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'core/theme/app_theme.dart';
import 'routing/app_router.dart';

void main() {
  runApp(const AfyaTechApp());
}

class AfyaTechApp extends StatelessWidget {
  const AfyaTechApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'AfyaTech',
      theme: AppTheme.lightTheme,
      routerConfig: appRouter,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en'),
        Locale('ar'),
      ],
      debugShowCheckedModeBanner: false,
    );
  }
}
'''

for file_path, content in files.items():
    full_path = os.path.join(base, file_path)
    os.makedirs(os.path.dirname(full_path), exist_ok=True)
    with io.open(full_path, "w", encoding="utf-8") as f:
        f.write(content)

print("Files written successfully.")
