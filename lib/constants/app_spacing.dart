import 'package:flutter/material.dart';

class AppSpacing {
  AppSpacing._();

  // ── Spacing Values ────────────────────────────────────────────
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 12.0;
  static const double lg = 16.0;
  static const double xl = 20.0;
  static const double xxl = 24.0;
  static const double xxxl = 32.0;
  static const double huge = 40.0;
  static const double massive = 60.0;

  // ── Padding Presets ───────────────────────────────────────────
  static const EdgeInsets screenPadding =
      EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0);

  static const EdgeInsets cardPadding = EdgeInsets.all(20.0);

  static const EdgeInsets chipPadding =
      EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0);

  static const EdgeInsets sectionPadding =
      EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0);

  // ── Border Radius ─────────────────────────────────────────────
  static const double radiusCard = 24.0;
  static const double radiusButton = 14.0;
  static const double radiusPill = 50.0;
  static const double radiusSmall = 12.0;
  static const double radiusMedium = 16.0;
  static const double radiusLarge = 28.0;
  static const double radiusImage = 22.0;

  static BorderRadius get borderRadiusCard =>
      BorderRadius.circular(radiusCard);
  static BorderRadius get borderRadiusButton =>
      BorderRadius.circular(radiusButton);
  static BorderRadius get borderRadiusPill =>
      BorderRadius.circular(radiusPill);
  static BorderRadius get borderRadiusSmall =>
      BorderRadius.circular(radiusSmall);
  static BorderRadius get borderRadiusMedium =>
      BorderRadius.circular(radiusMedium);
  static BorderRadius get borderRadiusLarge =>
      BorderRadius.circular(radiusLarge);
  static BorderRadius get borderRadiusImage =>
      BorderRadius.circular(radiusImage);

  // ── Icon Sizes ────────────────────────────────────────────────
  static const double iconSmall = 18.0;
  static const double iconMedium = 22.0;
  static const double iconLarge = 28.0;
  static const double iconXl = 36.0;

  // ── Bottom Nav ────────────────────────────────────────────────
  static const double bottomNavHeight = 75.0;
  static const double fabSize = 68.0;
}
