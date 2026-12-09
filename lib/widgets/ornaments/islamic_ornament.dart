import 'dart:math' as math;
import 'package:flutter/material.dart';

/// Islamic geometric ornament widgets and custom painters inspired by
/// classical Islamic arabesque strapwork, Rub el Hizb 8-pointed star geometry,
/// and modern Islamic app design (such as the NU Online header arch & watermark).
class IslamicOrnament {
  IslamicOrnament._();

  /// Builds an 8-pointed star Path (Rub el Hizb / Khatim Sulayman)
  /// centered at [center] with outer tip radius [outerRadius].
  /// Inner dips are mathematically computed at the intersection of two rotated squares.
  static Path build8PointedStarPath(Offset center, double outerRadius) {
    final path = Path();
    // In an octagram made of two equal concentric squares of side 2s:
    // Outer vertex distance R = s * sqrt(2)
    // Inner intersection distance r = R / (sqrt(2) * cos(pi / 8)) ≈ R * 0.76536686
    final double innerRadius = outerRadius * 0.76536686;

    for (int i = 0; i < 16; i++) {
      final double angle = (i * math.pi / 8) - (math.pi / 2);
      final double r = (i % 2 == 0) ? outerRadius : innerRadius;
      final double x = center.dx + r * math.cos(angle);
      final double y = center.dy + r * math.sin(angle);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();
    return path;
  }

  /// Builds a regular octagon path centered at [center].
  static Path buildOctagonPath(Offset center, double radius) {
    final path = Path();
    for (int i = 0; i < 8; i++) {
      final double angle = (i * math.pi / 4) - (math.pi / 8);
      final double x = center.dx + radius * math.cos(angle);
      final double y = center.dy + radius * math.sin(angle);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();
    return path;
  }
}

/// A CustomPainter that draws the Islamic Corner Pattern as seen in
/// user reference images (Image 1 & 2): 8-pointed stars, interlaced strapwork,
/// intersecting circular rings, and radiating 45-degree corner framing.
class IslamicCornerPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final bool showRings;
  final Alignment corner;

  const IslamicCornerPainter({
    this.color = const Color(0xFFFDE68A),
    this.strokeWidth = 1.4,
    this.showRings = true,
    this.corner = Alignment.topRight,
  });

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();

    // Adjust canvas coordinate system based on target corner.
    // Default coordinate system assumes TopRight corner (origin at top-right).
    if (corner == Alignment.topRight) {
      // (w, 0) is corner origin
      canvas.translate(size.width, 0);
      canvas.scale(-1, 1);
    } else if (corner == Alignment.bottomRight) {
      canvas.translate(size.width, size.height);
      canvas.scale(-1, -1);
    } else if (corner == Alignment.bottomLeft) {
      canvas.translate(0, size.height);
      canvas.scale(1, -1);
    }
    // For Alignment.topLeft, no translation needed. (0,0) is origin.

    final strokePaint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final fillPaint = Paint()
      ..color = color.withValues(alpha: color.a * 0.18)
      ..style = PaintingStyle.fill;

    final double w = size.width;
    final double h = size.height;
    final double minDim = math.min(w, h);

    // 1. Double Outer Frame Lines (Top and Left borders)
    canvas.drawLine(const Offset(0, 0), Offset(w, 0), strokePaint);
    canvas.drawLine(const Offset(0, 0), Offset(0, h), strokePaint);

    final double offsetBorder = minDim * 0.08;
    canvas.drawLine(
      Offset(offsetBorder, offsetBorder),
      Offset(w, offsetBorder),
      strokePaint,
    );
    canvas.drawLine(
      Offset(offsetBorder, offsetBorder),
      Offset(offsetBorder, h),
      strokePaint,
    );

    // 2. Diagonal Arabesque Guideline / Framing
    final double starRadius = minDim * 0.16;
    final double smallStarRadius = minDim * 0.10;

    // Primary central 8-pointed star along 45 degree axis
    final Offset centerStar1 = Offset(minDim * 0.46, minDim * 0.46);
    final pathStar1 = IslamicOrnament.build8PointedStarPath(centerStar1, starRadius);
    canvas.drawPath(pathStar1, fillPaint);
    canvas.drawPath(pathStar1, strokePaint);

    // Inner concentric octagon in primary star
    final pathOct1 = IslamicOrnament.buildOctagonPath(centerStar1, starRadius * 0.45);
    canvas.drawPath(pathOct1, strokePaint);

    // 3. Flanking 8-pointed stars (Top & Left)
    final Offset centerStarTop = Offset(minDim * 0.72, minDim * 0.24);
    if (centerStarTop.dx + starRadius < w * 1.05) {
      final pathStarTop = IslamicOrnament.build8PointedStarPath(centerStarTop, starRadius * 0.85);
      canvas.drawPath(pathStarTop, fillPaint);
      canvas.drawPath(pathStarTop, strokePaint);
      canvas.drawPath(
        IslamicOrnament.buildOctagonPath(centerStarTop, starRadius * 0.38),
        strokePaint,
      );
    }

    final Offset centerStarLeft = Offset(minDim * 0.24, minDim * 0.72);
    if (centerStarLeft.dy + starRadius < h * 1.05) {
      final pathStarLeft = IslamicOrnament.build8PointedStarPath(centerStarLeft, starRadius * 0.85);
      canvas.drawPath(pathStarLeft, fillPaint);
      canvas.drawPath(pathStarLeft, strokePaint);
      canvas.drawPath(
        IslamicOrnament.buildOctagonPath(centerStarLeft, starRadius * 0.38),
        strokePaint,
      );
    }

    // 4. Smaller corner star near origin
    final Offset centerStarOrigin = Offset(minDim * 0.22, minDim * 0.22);
    final pathOriginStar = IslamicOrnament.build8PointedStarPath(centerStarOrigin, smallStarRadius);
    canvas.drawPath(pathOriginStar, fillPaint);
    canvas.drawPath(pathOriginStar, strokePaint);

    // 5. Interlocking Geometric Bands & Strapwork
    // Diagonal lines connecting corners and stars
    final bandPaint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth * 0.85
      ..style = PaintingStyle.stroke;

    // Connect origin area to central star
    canvas.drawLine(
      Offset(centerStarOrigin.dx + smallStarRadius * 0.7, centerStarOrigin.dy + smallStarRadius * 0.7),
      Offset(centerStar1.dx - starRadius * 0.7, centerStar1.dy - starRadius * 0.7),
      bandPaint,
    );

    // Diagonal straps extending towards edge
    canvas.drawLine(
      Offset(centerStar1.dx + starRadius * 0.7, centerStar1.dy + starRadius * 0.7),
      Offset(minDim * 0.95, minDim * 0.95),
      bandPaint,
    );

    // Lateral straps connecting stars
    canvas.drawLine(
      Offset(centerStar1.dx + starRadius * 0.5, centerStar1.dy - starRadius * 0.3),
      Offset(centerStarTop.dx - starRadius * 0.5, centerStarTop.dy + starRadius * 0.3),
      bandPaint,
    );
    canvas.drawLine(
      Offset(centerStar1.dx - starRadius * 0.3, centerStar1.dy + starRadius * 0.5),
      Offset(centerStarLeft.dx + starRadius * 0.3, centerStarLeft.dy - starRadius * 0.5),
      bandPaint,
    );

    // 6. Intersecting Rings (Halaqah) from Image 2
    if (showRings) {
      final ringPaint = Paint()
        ..color = color
        ..strokeWidth = strokeWidth * 1.1
        ..style = PaintingStyle.stroke;

      final double ringRadius = minDim * 0.07;
      // Ring placed at the junction between central star and side bands
      canvas.drawCircle(Offset(minDim * 0.58, minDim * 0.35), ringRadius, ringPaint);
      canvas.drawCircle(Offset(minDim * 0.35, minDim * 0.58), ringRadius, ringPaint);

      // Small accent squares
      final sqPaint = Paint()
        ..color = color
        ..strokeWidth = strokeWidth * 0.9
        ..style = PaintingStyle.stroke;
      final double sqSize = minDim * 0.05;
      canvas.drawRect(
        Rect.fromCenter(
          center: Offset(minDim * 0.78, minDim * 0.60),
          width: sqSize,
          height: sqSize,
        ),
        sqPaint,
      );
      canvas.drawRect(
        Rect.fromCenter(
          center: Offset(minDim * 0.60, minDim * 0.78),
          width: sqSize,
          height: sqSize,
        ),
        sqPaint,
      );
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant IslamicCornerPainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.strokeWidth != strokeWidth ||
        oldDelegate.showRings != showRings ||
        oldDelegate.corner != corner;
  }
}

/// A widget that renders the Islamic Corner Ornament at specified size and alignment.
class IslamicCornerOrnament extends StatelessWidget {
  final double size;
  final Color color;
  final double opacity;
  final Alignment corner;
  final double strokeWidth;
  final bool showRings;

  const IslamicCornerOrnament({
    super.key,
    this.size = 140,
    this.color = const Color(0xFFFDE68A),
    this.opacity = 0.22,
    this.corner = Alignment.topRight,
    this.strokeWidth = 1.3,
    this.showRings = true,
  });

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Opacity(
        opacity: opacity.clamp(0.0, 1.0),
        child: SizedBox(
          width: size,
          height: size,
          child: CustomPaint(
            painter: IslamicCornerPainter(
              color: color,
              strokeWidth: strokeWidth,
              showRings: showRings,
              corner: corner,
            ),
          ),
        ),
      ),
    );
  }
}

/// Painter that renders subtle repeating Islamic geometric star tessellation
/// as a luxury watermark across page backgrounds or cards.
class IslamicLatticeWatermarkPainter extends CustomPainter {
  final Color color;
  final double spacing;
  final double starRadius;
  final double strokeWidth;

  const IslamicLatticeWatermarkPainter({
    this.color = const Color(0xFF003527),
    this.spacing = 72.0,
    this.starRadius = 16.0,
    this.strokeWidth = 0.9,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final fillPaint = Paint()
      ..color = color.withValues(alpha: color.a * 0.35)
      ..style = PaintingStyle.fill;

    final int cols = (size.width / spacing).ceil() + 1;
    final int rows = (size.height / spacing).ceil() + 1;

    for (int c = 0; c < cols; c++) {
      for (int r = 0; r < rows; r++) {
        final double cx = c * spacing;
        final double cy = r * spacing;

        // Draw 8-pointed star at each node
        final starPath = IslamicOrnament.build8PointedStarPath(
          Offset(cx, cy),
          starRadius,
        );
        canvas.drawPath(starPath, paint);

        // Draw diagonal connectors between stars
        final double half = spacing / 2;
        final Offset centerDiamond = Offset(cx + half, cy + half);
        if (centerDiamond.dx < size.width + spacing &&
            centerDiamond.dy < size.height + spacing) {
          final diamondPath = IslamicOrnament.build8PointedStarPath(
            centerDiamond,
            starRadius * 0.6,
          );
          canvas.drawPath(diamondPath, fillPaint);
          canvas.drawPath(diamondPath, paint);

          // Connecting lines to form the Islamic strapwork lattice
          canvas.drawLine(
            Offset(cx + starRadius, cy),
            Offset(cx + half - starRadius * 0.4, cy + half - starRadius * 0.4),
            paint,
          );
          canvas.drawLine(
            Offset(cx, cy + starRadius),
            Offset(cx + half - starRadius * 0.4, cy + half + starRadius * 0.4),
            paint,
          );
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant IslamicLatticeWatermarkPainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.spacing != spacing ||
        oldDelegate.starRadius != starRadius ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}

/// A subtle full-area Islamic watermark pattern widget based on the user-provided
/// Islamic geometric tessellation pattern (Girih rosettes and 8-pointed stars).
class IslamicWatermarkBackground extends StatelessWidget {
  final Color color;
  final double opacity;
  final double scale;
  final Widget? child;

  const IslamicWatermarkBackground({
    super.key,
    this.color = const Color(0xFF003527),
    this.opacity = 0.055,
    this.scale = 2.4,
    // Kept optional for backward compatibility
    double? spacing,
    double? starRadius,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    final c = child;
    return Stack(
      fit: StackFit.expand,
      children: [
        // Exact User Islamic Pattern Watermark Layer
        Positioned.fill(
          child: IgnorePointer(
            child: Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: const AssetImage('assets/images/islamic_pattern.png'),
                  repeat: ImageRepeat.repeat,
                  scale: scale,
                  colorFilter: ColorFilter.mode(
                    color.withValues(alpha: opacity.clamp(0.0, 1.0)),
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
          ),
        ),
        // Child content if provided
        ?c,
      ],
    );
  }
}

/// A corner ornament widget using the user's uploaded Islamic geometric pattern,
/// with a soft gradient fade from the specified corner.
class IslamicPatternCorner extends StatelessWidget {
  final double width;
  final double height;
  final Color color;
  final double opacity;
  final Alignment corner;

  const IslamicPatternCorner({
    super.key,
    double? width,
    double? height,
    double? size,
    this.color = const Color(0xFFFDE68A),
    this.opacity = 0.25,
    Alignment? corner,
    Alignment? alignment,
  })  : width = size ?? width ?? 160,
        height = size ?? height ?? 140,
        corner = alignment ?? corner ?? Alignment.topRight;

  @override
  Widget build(BuildContext context) {
    final Alignment gradientStart = corner;
    final Alignment gradientEnd = corner == Alignment.topRight
        ? Alignment.bottomLeft
        : corner == Alignment.topLeft
            ? Alignment.bottomRight
            : corner == Alignment.bottomRight
                ? Alignment.topLeft
                : Alignment.topRight;

    return IgnorePointer(
      child: SizedBox(
        width: width,
        height: height,
        child: ShaderMask(
          shaderCallback: (bounds) {
            return LinearGradient(
              begin: gradientStart,
              end: gradientEnd,
              colors: [
                Colors.white,
                Colors.white.withValues(alpha: 0.65),
                Colors.transparent,
              ],
              stops: const [0.0, 0.45, 1.0],
            ).createShader(bounds);
          },
          blendMode: BlendMode.dstIn,
          child: Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: const AssetImage('assets/images/islamic_pattern.png'),
                fit: BoxFit.cover,
                alignment: corner,
                colorFilter: ColorFilter.mode(
                  color.withValues(alpha: opacity.clamp(0.0, 1.0)),
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Custom Clipper that produces the classical Islamic Mihrab / Dome Arch
/// (kubah / ogee arch) curve as seen in the NU Online header (Image 3).
class IslamicArchClipper extends CustomClipper<Path> {
  final double archDepth; // depth of the arch curve in px

  const IslamicArchClipper({this.archDepth = 36.0});

  @override
  Path getClip(Size size) {
    final path = Path();
    final double w = size.width;
    final double h = size.height;
    final double archH = archDepth.clamp(12.0, h * 0.5);

    path.moveTo(0, 0);
    path.lineTo(w, 0);
    path.lineTo(w, h - archH);

    // Islamic Ogee / Mihrab Arch Curve along the bottom edge
    // Right half curve to apex:
    final double midX = w / 2;
    final double apexY = h;

    path.cubicTo(
      w * 0.85,
      h - archH,
      w * 0.65,
      apexY - (archH * 0.15),
      midX,
      apexY,
    );

    // Left half curve from apex to bottom-left:
    path.cubicTo(
      w * 0.35,
      apexY - (archH * 0.15),
      w * 0.15,
      h - archH,
      0,
      h - archH,
    );

    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant IslamicArchClipper oldClipper) {
    return oldClipper.archDepth != archDepth;
  }
}

/// An Islamic Header Backdrop widget inspired by NU Online (Image 3).
/// Features a deep emerald gradient, an Islamic Mihrab / Dome Arch silhouette,
/// embedded gold/emerald watermark lattice, and subtle glowing highlight.
class IslamicArchHeader extends StatelessWidget {
  final double height;
  final double archDepth;
  final Widget? child;
  final List<Color>? gradientColors;

  const IslamicArchHeader({
    super.key,
    this.height = 160,
    this.archDepth = 32,
    this.child,
    this.gradientColors,
  });

  @override
  Widget build(BuildContext context) {
    final c = child;
    final colors = gradientColors ??
        const [
          Color(0xFF002B1F),
          Color(0xFF064E3B),
          Color(0xFF095A44),
        ];

    return ClipPath(
      clipper: IslamicArchClipper(archDepth: archDepth),
      child: Container(
        height: height,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: colors,
          ),
        ),
        child: Stack(
          children: [
            // Embedded watermark lattice inside the green arch
            Positioned.fill(
              child: Opacity(
                opacity: 0.14,
                child: CustomPaint(
                  painter: IslamicLatticeWatermarkPainter(
                    color: const Color(0xFFFDE68A),
                    spacing: 60,
                    starRadius: 13,
                    strokeWidth: 0.8,
                  ),
                ),
              ),
            ),

            // Top-right Corner Arabesque
            const Positioned(
              top: 0,
              right: 0,
              child: IslamicCornerOrnament(
                size: 130,
                color: Color(0xFFFDE68A),
                opacity: 0.22,
                corner: Alignment.topRight,
              ),
            ),

            // Top-left Corner Arabesque
            const Positioned(
              top: 0,
              left: 0,
              child: IslamicCornerOrnament(
                size: 130,
                color: Color(0xFFFDE68A),
                opacity: 0.22,
                corner: Alignment.topLeft,
              ),
            ),

            // Inner content
            if (c != null) Positioned.fill(child: c),
          ],
        ),
      ),
    );
  }
}
