import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTextStyles {
  static final heading = GoogleFonts.playfairDisplay(
    fontSize: 22,
    textStyle: TextStyle(),
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );

  static final subtitle = GoogleFonts.inter(
    fontSize: 14,
    color: AppColors.textSecondary,
  );

  static final label = GoogleFonts.inter(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: AppColors.textSecondary,
    letterSpacing: 0.3,
  );

  static final fieldValue = GoogleFonts.inter(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  static final button = GoogleFonts.inter(
    fontSize: 15,
    fontWeight: FontWeight.w700,
    color: Colors.white,
  );
}
