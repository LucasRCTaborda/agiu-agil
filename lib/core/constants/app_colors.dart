import 'package:flutter/material.dart';

/// Paleta de cores oficial do Agiu Ágil
/// Inspirada no design system das telas do aplicativo
class AppColors {
  AppColors._();

  // ──────────────────────────────────────────────
  // TEMA ESCURO (Dark Theme) — telas principais
  // ──────────────────────────────────────────────
  static const Color darkBackground    = Color(0xFF0D0D1A);
  static const Color darkSurface       = Color(0xFF151528);
  static const Color darkCard          = Color(0xFF1C1C35);
  static const Color darkCardElevated  = Color(0xFF232340);
  static const Color darkBorder        = Color(0xFF2A2A4A);

  // ──────────────────────────────────────────────
  // TEMA CLARO (Light Theme) — telas de onboarding/formulários
  // ──────────────────────────────────────────────
  static const Color lightBackground   = Color(0xFFF2F2F5);
  static const Color lightSurface      = Color(0xFFFFFFFF);
  static const Color lightCard         = Color(0xFFFFFFFF);
  static const Color lightBorder       = Color(0xFFE0E0E8);

  // ──────────────────────────────────────────────
  // CORES DE ACENTO / BRAND
  // ──────────────────────────────────────────────
  static const Color primaryBlue       = Color(0xFF2979FF);
  static const Color primaryBlueDark   = Color(0xFF1A5FCC);
  static const Color primaryBlueLight  = Color(0xFF5C9EFF);

  static const Color accentGreen       = Color(0xFF00C853);
  static const Color accentGreenLight  = Color(0xFF69F0AE);
  static const Color accentGreenDark   = Color(0xFF009624);

  static const Color accentOrange      = Color(0xFFFF6B35);
  static const Color accentYellow      = Color(0xFFFFB300);

  // ──────────────────────────────────────────────
  // PRIORIDADES (conforme telas)
  // ──────────────────────────────────────────────
  static const Color priorityHigh      = Color(0xFFFF3D3D);
  static const Color priorityMedium    = Color(0xFFFFB300);
  static const Color priorityLow       = Color(0xFF4CAF50);

  // ──────────────────────────────────────────────
  // STATUS DE TAREFAS
  // ──────────────────────────────────────────────
  static const Color statusInProgress  = Color(0xFF2979FF);
  static const Color statusCompleted   = Color(0xFF00C853);
  static const Color statusPending     = Color(0xFFFFB300);
  static const Color statusAvailable   = Color(0xFF00C853);
  static const Color statusHidden      = Color(0xFFFF6B35);

  // ──────────────────────────────────────────────
  // TIPOGRAFIA
  // ──────────────────────────────────────────────
  static const Color textPrimaryDark   = Color(0xFFFFFFFF);
  static const Color textSecondaryDark = Color(0xFFB0B0CC);
  static const Color textTertiaryDark  = Color(0xFF6B6B8A);

  static const Color textPrimaryLight  = Color(0xFF111128);
  static const Color textSecondaryLight= Color(0xFF555570);
  static const Color textTertiaryLight = Color(0xFF9090AA);

  // ──────────────────────────────────────────────
  // GRADIENTES (Login Screen)
  // ──────────────────────────────────────────────
  static const LinearGradient splashGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFF0D0D1A),
      Color(0xFF151528),
      Color(0xFF0D0D1A),
    ],
    stops: [0.0, 0.5, 1.0],
  );

  static const LinearGradient blueGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF2979FF),
      Color(0xFF1A5FCC),
    ],
  );

  static const LinearGradient greenGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF00C853),
      Color(0xFF009624),
    ],
  );

  // ──────────────────────────────────────────────
  // BOTÃO PRINCIPAL (CTA preto, conforme telas)
  // ──────────────────────────────────────────────
  static const Color buttonPrimary     = Color(0xFF111128);
  static const Color buttonPrimaryText = Color(0xFFFFFFFF);

  // ──────────────────────────────────────────────
  // BOTTOM NAV
  // ──────────────────────────────────────────────
  static const Color navBarDark        = Color(0xFF111128);
  static const Color navBarLight       = Color(0xFFE8E8F0);
  static const Color navActiveBlue     = Color(0xFF2979FF);
  static const Color navInactive       = Color(0xFF6B6B8A);

  // ──────────────────────────────────────────────
  // SHADOWS
  // ──────────────────────────────────────────────
  static List<BoxShadow> cardShadowDark = [
    BoxShadow(
      color: Colors.black.withOpacity(0.4),
      blurRadius: 20,
      offset: const Offset(0, 8),
    ),
  ];

  static List<BoxShadow> cardShadowLight = [
    BoxShadow(
      color: Colors.black.withOpacity(0.08),
      blurRadius: 16,
      offset: const Offset(0, 4),
    ),
  ];

  static List<BoxShadow> glowBlue = [
    BoxShadow(
      color: primaryBlue.withOpacity(0.35),
      blurRadius: 24,
      offset: const Offset(0, 8),
    ),
  ];
}
