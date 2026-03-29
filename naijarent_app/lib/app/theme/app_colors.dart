import 'package:flutter/material.dart';

/// NaijaRent color palette — Nigerian-inspired design system
class AppColors {
  AppColors._();

  // ── Primary (Deep Nigerian Green) ──────────────────────
  static const Color primary = Color(0xFF1B5E20);
  static const Color primaryLight = Color(0xFF388E3C);
  static const Color primaryDark = Color(0xFF0D3B12);
  static const Color primarySurface = Color(0xFFE8F5E9);

  // ── Secondary (Gold / Amber) ───────────────────────────
  static const Color secondary = Color(0xFFF9A825);
  static const Color secondaryLight = Color(0xFFFDD835);
  static const Color secondaryDark = Color(0xFFF57F17);
  static const Color secondarySurface = Color(0xFFFFF8E1);

  // ── Accent (Coral) ────────────────────────────────────
  static const Color accent = Color(0xFFFF6B6B);
  static const Color accentLight = Color(0xFFFF8A80);
  static const Color accentDark = Color(0xFFD32F2F);

  // ── Neutral ───────────────────────────────────────────
  static const Color textPrimary = Color(0xFF1A1A2E);
  static const Color textSecondary = Color(0xFF5A5A72);
  static const Color textTertiary = Color(0xFF9E9EB8);
  static const Color textOnPrimary = Color(0xFFFFFFFF);
  static const Color textOnSecondary = Color(0xFF1A1A2E);

  // ── Surfaces ──────────────────────────────────────────
  static const Color background = Color(0xFFFAFAF5);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF5F5F0);
  static const Color cardSurface = Color(0xFFFFFFFF);
  static const Color divider = Color(0xFFE8E8E0);
  static const Color border = Color(0xFFDDDDD5);

  // ── Dark Mode Surfaces ────────────────────────────────
  static const Color darkBackground = Color(0xFF0D1B0F);
  static const Color darkSurface = Color(0xFF1A2B1C);
  static const Color darkSurfaceVariant = Color(0xFF243826);
  static const Color darkCardSurface = Color(0xFF1E2E20);
  static const Color darkDivider = Color(0xFF344536);
  static const Color darkBorder = Color(0xFF3E5340);
  static const Color darkTextPrimary = Color(0xFFF5F5F0);
  static const Color darkTextSecondary = Color(0xFFB8C5BA);
  static const Color darkTextTertiary = Color(0xFF7A8F7C);

  // ── Semantic ──────────────────────────────────────────
  static const Color success = Color(0xFF2E7D32);
  static const Color successLight = Color(0xFFE8F5E9);
  static const Color error = Color(0xFFD32F2F);
  static const Color errorLight = Color(0xFFFFEBEE);
  static const Color warning = Color(0xFFF57F17);
  static const Color warningLight = Color(0xFFFFF8E1);
  static const Color info = Color(0xFF1565C0);
  static const Color infoLight = Color(0xFFE3F2FD);

  // ── Gradients ─────────────────────────────────────────
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, Color(0xFF2E7D32)],
  );

  static const LinearGradient splashGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF0D3B12), Color(0xFF0A1F0C)],
  );

  static const LinearGradient goldGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFF9A825), Color(0xFFFFD54F)],
  );

  static const LinearGradient cardOverlayGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Colors.transparent, Color(0xCC000000)],
  );

  // ── Shadows ───────────────────────────────────────────
  static List<BoxShadow> get subtleShadow => [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.06),
      blurRadius: 8,
      offset: const Offset(0, 2),
    ),
  ];

  static List<BoxShadow> get mediumShadow => [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.10),
      blurRadius: 16,
      offset: const Offset(0, 4),
    ),
  ];

  static List<BoxShadow> get elevatedShadow => [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.14),
      blurRadius: 32,
      offset: const Offset(0, 8),
    ),
  ];
}
