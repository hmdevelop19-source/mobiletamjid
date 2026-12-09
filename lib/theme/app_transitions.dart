import 'package:flutter/material.dart';

/// Centralized smooth animation styles for dialogs, bottom sheets, and route transitions
class AppTransitions {
  /// Silky smooth bottom sheet animation with natural deceleration entering
  /// and responsive easing out.
  static const AnimationStyle bottomSheet = AnimationStyle(
    curve: Curves.easeOutCubic,
    reverseCurve: Curves.easeInCubic,
    duration: Duration(milliseconds: 320),
    reverseDuration: Duration(milliseconds: 250),
  );

  /// Fluid modal dialog animation style with gentle scale & fade curve.
  static const AnimationStyle dialog = AnimationStyle(
    curve: Curves.easeOutCubic,
    reverseCurve: Curves.easeInCubic,
    duration: Duration(milliseconds: 280),
    reverseDuration: Duration(milliseconds: 220),
  );
}
