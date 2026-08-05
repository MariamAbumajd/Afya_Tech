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
