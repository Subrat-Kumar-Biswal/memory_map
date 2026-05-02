import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // ── Core Palette ──────────────────────────────────────────────
  static const Color background = Color(0xFFF7F3EE);      // warm cream
  static const Color surface = Colors.white;
  static const Color primary = Color(0xFF243B53);          // deep navy
  static const Color accent = Color(0xFFFF8C42);           // soft orange
  static const Color secondary = Color(0xFFB8A1FF);        // lavender
  static const Color secondaryDark = Color(0xFF6C4BFF);    // deeper purple (CTA)

  // ── Text ──────────────────────────────────────────────────────
  static const Color textPrimary = Color(0xFF151A4B);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textHint = Color(0xFF9CA3AF);
  static const Color textOnPrimary = Colors.white;

  // ── Borders / Dividers ────────────────────────────────────────
  static const Color border = Color(0xFFE8E3D9);
  static const Color divider = Color(0xFFE5E7EB);

  // ── Mood Colors ───────────────────────────────────────────────
  static const Color moodHappy = Color(0xFFFFD93D);
  static const Color moodSad = Color(0xFF6BC5F8);
  static const Color moodAngry = Color(0xFFFF6B6B);
  static const Color moodLove = Color(0xFFFF5E8A);
  static const Color moodNeutral = Color(0xFFA0AEC0);
  static const Color moodExcited = Color(0xFFFF9A22);
  static const Color moodCalm = Color(0xFF56D89C);
  static const Color moodProud = Color(0xFFB8A1FF);

  // ── Map Pin Colors ────────────────────────────────────────────
  static const Color pinPurple = Color(0xFF7B52FF);
  static const Color pinPink = Color(0xFFFF5E8A);
  static const Color pinOrange = Color(0xFFFF9A22);
  static const Color pinBlue = Color(0xFF4A9DFF);
  static const Color pinGreen = Color(0xFF56D89C);

  // ── Glassmorphism / Overlay ───────────────────────────────────
  static Color glassWhite = Colors.white.withOpacity(0.75);
  static Color glassBorder = Colors.white.withOpacity(0.25);
  static Color overlayDark = Colors.black.withOpacity(0.35);
  static Color shadowLight = Colors.black.withOpacity(0.06);
  static Color shadowMedium = Colors.black.withOpacity(0.12);

  // ── Gradient Presets ──────────────────────────────────────────
  static const LinearGradient splashGradient = LinearGradient(
    colors: [Color(0xFF1B2B5E), Color(0xFF2D4080), Color(0xFF3D3070)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient accentGradient = LinearGradient(
    colors: [Color(0xFFFF8C42), Color(0xFFFF6B6B)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient purpleGradient = LinearGradient(
    colors: [Color(0xFF7B61FF), Color(0xFF6C4BFF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient lavenderGradient = LinearGradient(
    colors: [Color(0xFFE0D4FF), Color(0xFFF3EDFF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // ── Chip / Badge backgrounds ──────────────────────────────────
  static const Color chipPurpleBg = Color(0xFFF3EDFF);
  static const Color chipPurpleText = Color(0xFF6C4BFF);
  static const Color chipOrangeBg = Color(0xFFFFF4E6);
  static const Color chipGreenBg = Color(0xFFE8F8F0);

  // ── Status ────────────────────────────────────────────────────
  static const Color success = Color(0xFF22C55E);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color info = Color(0xFF3B82F6);
}
