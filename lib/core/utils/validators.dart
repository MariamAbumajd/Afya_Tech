import 'package:flutter/widgets.dart';

class Validators {
  static String? emailOrPhone(String? value, BuildContext context) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your email or phone number.';
    }
    value = value.trim();

    if (value.contains('@')) {
      // Email validation
      final emailRegex = RegExp(r"^[A-Za-z0-9_.-]+@[A-Za-z0-9_.-]+\.[A-Za-z]{2,}$");
      if (!emailRegex.hasMatch(value) || 
          '@'.allMatches(value).length != 1 || 
          value.contains(' ') || 
          value.contains('..') || 
          value.startsWith('.') || 
          value.endsWith('.')) {
        return 'Please enter a valid email address.';
      }
    } else {
      // Phone validation
      final phoneRegex = RegExp(r'^(010|011|012|015)[0-9]{8}$');
      if (!phoneRegex.hasMatch(value)) {
        return 'Please enter a valid Egyptian phone number.';
      }
    }
    return null;
  }

  static String? loginPassword(String? value, BuildContext context) {
    final errorMsg = 'Password must be at least 8 characters long and contain uppercase, lowercase, number, and special character.';
    if (value == null || value.trim().isEmpty) return errorMsg;
    value = value.trim();
    if (value.contains(RegExp(r'\s'))) return errorMsg;
    
    if (value.length < 8) return errorMsg;
    if (!RegExp(r'(?=.*[A-Z])').hasMatch(value)) return errorMsg;
    if (!RegExp(r'(?=.*[a-z])').hasMatch(value)) return errorMsg;
    if (!RegExp(r'(?=.*\d)').hasMatch(value)) return errorMsg;
    if (!RegExp(r'(?=.*[!@#$%^&*(),.?":{}|<>_~\-\+=/\\[\]`])').hasMatch(value)) return errorMsg;
    
    return null;
  }

  static String? email(String? value, BuildContext context) {
    if (value == null || value.isEmpty) return 'Required'; // Ideally use AppLocalizations.of(context)
    final emailRegex = RegExp(r"^[A-Za-z0-9_.-]+@[A-Za-z0-9_.-]+\.[A-Za-z]{2,}$");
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
    if (value != original) return 'Passwords do not match.';
    return null;
  }

  static String? phone(String? value, BuildContext context) {
    if (value == null || value.isEmpty) return 'Required';
    if (!RegExp(r'^\+?[0-9]{7,15}$').hasMatch(value)) return 'Invalid phone';
    return null;
  }

  static String? firstName(String? value, BuildContext context) {
    if (value == null || value.trim().isEmpty) return 'Please enter a valid first name.';
    value = value.trim();
    if (value.length < 2) return 'Please enter a valid first name.';
    final nameRegex = RegExp(r'^[\u0600-\u06FFa-zA-Z]+$');
    if (!nameRegex.hasMatch(value)) return 'Please enter a valid first name.';
    return null;
  }

  static String? lastName(String? value, BuildContext context) {
    if (value == null || value.trim().isEmpty) return 'Please enter a valid first name.';
    value = value.trim();
    if (value.length < 2) return 'Please enter a valid first name.';
    final nameRegex = RegExp(r'^[\u0600-\u06FFa-zA-Z]+$');
    if (!nameRegex.hasMatch(value)) return 'Please enter a valid first name.';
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

  static String? aboutDoctor(String? value, BuildContext context) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter a valid doctor description.';
    }
    value = value.trim();
    if (!RegExp(r'[a-zA-Z0-9\u0600-\u06FF]').hasMatch(value)) {
      return 'Please enter a valid doctor description.';
    }
    if (value.length < 20 || value.length > 500) {
      return 'Please enter a valid doctor description.';
    }
    return null;
  }

  static String? academicQualifications(String? value, BuildContext context) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter valid academic qualifications.';
    }
    value = value.trim();
    if (!RegExp(r'[a-zA-Z0-9\u0600-\u06FF]').hasMatch(value)) {
      return 'Please enter valid academic qualifications.';
    }
    if (value.length > 300) {
      return 'Please enter valid academic qualifications.';
    }
    // Allow: Letters, Numbers, Spaces, Comma, Period, Hyphen, Parentheses, Slash, Ampersand, Apostrophe
    // Since we support Arabic in other places (e.g. name), let's include Arabic letters too just in case? 
    // The prompt says "Allow: Letters Numbers Spaces Comma Period Hyphen Parentheses Slash Ampersand Apostrophe"
    if (!RegExp(r"^[a-zA-Z0-9\u0600-\u06FF ,.\-()\/&']+$").hasMatch(value)) {
      return 'Please enter valid academic qualifications.';
    }
    return null;
  }

  static String? clinicName(String? value, BuildContext context) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter a valid clinic name.';
    }
    value = value.trim();
    if (!RegExp(r'^[\u0600-\u06FFa-zA-Z0-9\s.,!?-]+$').hasMatch(value)) {
      return 'Please enter a valid clinic name.';
    }
    return null;
  }

  static String? consultationFee(String? value, BuildContext context) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter a valid consultation fee.';
    }
    value = value.trim();
    if (!RegExp(r'^\d+(\.\d+)?$').hasMatch(value)) {
      return 'Please enter a valid consultation fee.';
    }
    final fee = double.tryParse(value);
    if (fee == null || fee <= 0) {
      return 'Please enter a valid consultation fee.';
    }
    return null;
  }

  static String? egyptianPhone(String? value, BuildContext context) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter a valid Egyptian phone number.';
    }
    value = value.trim();
    final phoneRegex = RegExp(r'^(010|011|012|015)[0-9]{8}$');
    if (!phoneRegex.hasMatch(value)) {
      return 'Please enter a valid Egyptian phone number.';
    }
    return null;
  }
}
