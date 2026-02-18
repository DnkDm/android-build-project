import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Base shortcut for Literata font
TextStyle get myFont => GoogleFonts.literata();

extension MyFontExtension on TextStyle {
  TextStyle get light => copyWith(fontWeight: FontWeight.w300);
  TextStyle get regular => copyWith(fontWeight: FontWeight.w400);
  TextStyle get bold => copyWith(fontWeight: FontWeight.w800);
}
