import 'package:flutter/material.dart';

/// Colors extracted directly from the Ipeya design.
class AppColors {
  // Brand purple (top headers, primary buttons)
  static const Color primaryPurple = Color(0xFF8B6FD6); // header gradient base
  static const Color primaryPurpleDark = Color(0xFF7B5FCB);
  static const Color buttonPurple = Color(0xFF8466D4); // filled buttons
  static const Color lightPurpleCard = Color(0xFFEDE7FA); // step cards bg
  static const Color lightPurpleField = Color(0xFFFFFFFF); // inner field on card
  static const Color chipPurple = Color(0xFFEDE7FA);
  static const Color avatarPurple = Color(0xFFEDE7FA);

  // SOS reds
  static const Color sosCore = Color(0xFFF2453D); // solid center
  static const Color sosRing1 = Color(0x33F2453D); // outer faint
  static const Color sosRing2 = Color(0x55F2453D);
  static const Color sosRing3 = Color(0x88F2453D);

  // Text
  static const Color textDark = Color(0xFF2D2D3A);
  static const Color textGrey = Color(0xFF8A8A9A);
  static const Color textLightGrey = Color(0xFFB5B5C0);
  static const Color white = Color(0xFFFFFFFF);

  // Backgrounds
  static const Color scaffoldBg = Color(0xFFFFFFFF);
  static const Color homeBg = Color(0xFFFAFAFC);
  static const Color fieldBg = Color(0xFFF5F4F8);
  static const Color quickActionBg = Color(0xFFF3F1FA);

  // Alerts / status
  static const Color alertRedBg = Color(0xFFFDECEC);
  static const Color alertRed = Color(0xFFF2453D);
  static const Color alertGreen = Color(0xFF34C759);
  static const Color alertOrangeBg = Color(0xFFFFF4E5);
  static const Color alertOrange = Color(0xFFFF9F0A);
  static const Color statusGreen = Color(0xFF34C759);

  // Borders
  static const Color border = Color(0xFFE5E4EC);

  static const LinearGradient headerGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF9277D9), Color(0xFF8466D4)],
  );
}
