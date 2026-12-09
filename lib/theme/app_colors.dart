import 'package:flutter/material.dart';

class AppColors {
  // PPMU Panyeppen Official Logo URL
  static const String logoUrl =
      'https://lh3.googleusercontent.com/aida-public/AB6AXuCR1m5SdMYoVCEk4fTnin8JeJJNjIwA2qmOjeaWhQNFhV25kYUrtf5YmqeYyb3CbfCj2IS4hljY-uZhX_a5rxfbbjOlxHlH3fN995a80DISCV1Vo4cktrDmbcet4MBZlSMD9g0ulPnkkJ2pFSbd8xYTVWUvWfIEdPNeQ1u1isoX8on4cc1bDrN0Qr4lxoPnjzIVPmkkxXBkpf6Us-ttPvgbhhnnlCVA3_D_eTwAXZgv4zRqIK8wcL_RBg';

  // Brand & Emerald Palettes
  static const Color primary = Color(0xFF003527);
  static const Color primaryContainer = Color(0xFF064E3B);
  static const Color primaryFixed = Color(0xFFB0F0D6);
  static const Color primaryFixedDim = Color(0xFF95D3BA);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color onPrimaryContainer = Color(0xFF80BEA6);
  static const Color onPrimaryFixed = Color(0xFF002117);

  // Amber / Gold Secondary Palettes
  static const Color secondary = Color(0xFF904D00);
  static const Color secondaryContainer = Color(0xFFFE932C);
  static const Color secondaryFixed = Color(0xFFFFDCC3);
  static const Color secondaryFixedDim = Color(0xFFFFB77D);
  static const Color onSecondary = Color(0xFFFFFFFF);
  static const Color onSecondaryContainer = Color(0xFF663500);
  static const Color onSecondaryFixed = Color(0xFF2F1500);

  // Tertiary Islamic Pine
  static const Color tertiary = Color(0xFF003623);
  static const Color tertiaryContainer = Color(0xFF004F34);
  static const Color tertiaryFixed = Color(0xFF6FFBBE);
  static const Color tertiaryFixedDim = Color(0xFF4EDEA3);
  static const Color onTertiary = Color(0xFFFFFFFF);
  static const Color onTertiaryContainer = Color(0xFF31C98F);
  static const Color onTertiaryFixed = Color(0xFF002113);

  // Surfaces & Backgrounds
  static const Color surface = Color(0xFFF9F9FF);
  static const Color surfaceDim = Color(0xFFCFDAF2);
  static const Color surfaceBright = Color(0xFFF9F9FF);
  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color surfaceContainerLow = Color(0xFFF0F3FF);
  static const Color surfaceContainer = Color(0xFFE7EEFF);
  static const Color surfaceContainerHigh = Color(0xFFDEE8FF);
  static const Color surfaceContainerHighest = Color(0xFFD8E3FB);
  static const Color surfaceVariant = Color(0xFFD8E3FB);
  static const Color surfaceTint = Color(0xFF2B6954);

  // Text & Outlines
  static const Color onSurface = Color(0xFF111C2D);
  static const Color onSurfaceVariant = Color(0xFF404944);
  static const Color outline = Color(0xFF707974);
  static const Color outlineVariant = Color(0xFFBFC9C3);

  // Status & Error
  static const Color error = Color(0xFFBA1A1A);
  static const Color errorContainer = Color(0xFFFFDAD6);
  static const Color onError = Color(0xFFFFFFFF);
  static const Color onErrorContainer = Color(0xFF93000A);
  static const Color success = Color(0xFF10B981);
  static const Color successContainer = Color(0xFFD1FAE5);

  // Gold Accents
  static const Color gold400 = Color(0xFFFBBF24);
  static const Color gold500 = Color(0xFFF59E0B);
  static const Color gold600 = Color(0xFFD97706);

  // Emerald Dark Tones
  static const Color emerald850 = Color(0xFF064E3B);
  static const Color emerald900 = Color(0xFF04392B);
  static const Color emerald950 = Color(0xFF02241B);
  static const Color emeraldGlow = Color(0xFF10B981);

  // Gradients
  static const LinearGradient splashGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFF0A382C),
      Color(0xFF062C22),
      Color(0xFF031D17),
    ],
  );

  static const LinearGradient heroCardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF02241B),
      Color(0xFF064E3B),
      Color(0xFF0B5340),
    ],
  );

  static const LinearGradient ktsDaffaGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF003527),
      Color(0xFF064E3B),
      Color(0xFF004F34),
    ],
  );

  static const LinearGradient ktsSitiGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF003623),
      Color(0xFF064E3B),
      Color(0xFF904D00),
    ],
  );

  static const LinearGradient purpleFlyerGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF2E1065),
      Color(0xFF1E1B4B),
      Color(0xFF04392B),
    ],
  );
}
