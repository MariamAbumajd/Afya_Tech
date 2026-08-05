import 'package:flutter/material.dart';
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
