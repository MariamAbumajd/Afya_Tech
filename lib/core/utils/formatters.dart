import 'package:flutter/services.dart';

class EmailOrPhoneFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    String text = newValue.text;
    
    // Trim automatically? The prompt says "Trim automatically" for email.
    // If we trim automatically, we can just strip leading/trailing spaces, 
    // but in a formatter, stripping spaces while typing can be weird (e.g. typing a space in the middle). 
    // We will just remove all spaces for email, and for phone.
    
    if (text.isEmpty) return newValue;

    // Check if it starts with digit or +
    final isPhone = RegExp(r'^[\+0-9]').hasMatch(text);

    if (isPhone) {
      // Phone rules: Allow digits only, optional leading "+", limit to 11 digits.
      // Remove all characters except digits and leading +
      String formatted = '';
      for (int i = 0; i < text.length; i++) {
        if (i == 0 && text[i] == '+') {
          formatted += '+';
        } else if (RegExp(r'[0-9]').hasMatch(text[i])) {
          formatted += text[i];
        }
      }
      
      // Limit to 11 digits (if + is there, length can be 11 or 12?)
      // Prompt says "Limit to 11 digits". I'll count digits.
      int digitCount = formatted.replaceAll('+', '').length;
      if (digitCount > 11) {
        return oldValue;
      }
      text = formatted;
    } else {
      // Email rules:
      // Prevent spaces
      text = text.replaceAll(' ', '');
      
      // Prevent leading '.'
      if (text.startsWith('.')) {
        return oldValue;
      }

      // Prevent multiple '@'
      if ('@'.allMatches(text).length > 1) {
        return oldValue;
      }

      // Prevent consecutive '..'
      if (text.contains('..')) {
        return oldValue;
      }
    }

    if (text != newValue.text) {
      return newValue.copyWith(
        text: text,
        selection: TextSelection.collapsed(offset: text.length),
      );
    }
    
    return newValue;
  }
}

class NoWhitespaceFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    if (newValue.text.contains(RegExp(r'\s'))) {
      return oldValue;
    }
    return newValue;
  }
}

class EgyptianPhoneFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    String text = newValue.text;
    
    if (text.isEmpty) return newValue;

    // Digits only
    if (RegExp(r'[^0-9]').hasMatch(text)) return oldValue;

    // Max length 11
    if (text.length > 11) return oldValue;

    // Prefix validation
    if (text.isNotEmpty && text[0] != '0') return oldValue;
    if (text.length >= 2 && text.substring(0, 2) != '01') return oldValue;
    if (text.length >= 3 && !['010', '011', '012', '015'].contains(text.substring(0, 3))) {
      return oldValue;
    }

    return newValue;
  }
}
