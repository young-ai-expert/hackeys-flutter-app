import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors
  static const Color primaryBlue = Color(0xFF2563EB);
  static const Color lightBlue = Color(0xFFE3F2FD);
  static const Color accentBlue = Color(0xFF42A5F5);
  
  // Secondary Colors
  static const Color successGreen = Color(0xFF10B981);
  static const Color lightGreen = Color(0xFFE8F5E8);
  static const Color warningOrange = Color(0xFFF59E0B);
  static const Color lightOrange = Color(0xFFFFF3E0);
  static const Color errorRed = Color(0xFFEF4444);
  static const Color lightRed = Color(0xFFFFEBEE);
  
  // Neutral Colors
  static const Color white = Color(0xFFFFFFFF);
  static const Color lightGray = Color(0xFFF9FAFB);
  static const Color mediumGray = Color(0xFFE5E7EB);
  static const Color darkGray = Color(0xFF6B7280);
  static const Color textPrimary = Color(0xFF1F2937);
  static const Color textSecondary = Color(0xFF6B7280);
  
  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [lightBlue, white],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}
