import 'dart:math' as math;

// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../theme/safar_theme.dart';

/// Descriptor for a numbered stop marker rendered along [SafariRoadPainter].
class RoadStopNode {
  final int number;
  final String label;

  /// Normalized position along the road in [0.0, 1.0].
  final double position;
  final Color color;

  const RoadStopNode({
    required this.number,
    required this.label,
    required this.position,
    this.color = SafarColors.emeraldBright,
  });
}

/// Reusable dark-mode 2D road painter with asphalt deck, dashed centerline,
/// emerald progress trail, and optional numbered stop nodes.
class SafariRoadPainter extends CustomPainter {
  final double progress;
  final double dashPhase;
  final double curveAmplitude;
  final List<RoadStopNode> stops;
  final Color roadColor;
  final Color progressColor;

  const SafariRoadPainter({
    this.progress = 0.0,
    this.dashPhase = 0.0,
    this.curveAmplitude = 0.0,
    this.stops = const [],
    this.roadColor = const Color(0xFF1A2430),
    this.progressColor = SafarColors.emeraldBright,
  });

  /// Computes a point along the road for normalized [t] in [0.0, 1.0].
  Offset pointAt(Size size, double t) {
    final clamped = t.clamp(0.0, 1.0);
    final padX = 24.0;
    final usableW = math.max(1.0, size.width - padX * 2);
    final x = padX + usableW * clamped;
    final y =
        size.height * 0.56 + math.sin(clamped * math.pi) * curveAmplitude;
    return Offset(x, y);
  }

  @override
  void paint(Canvas canvas, Size size) {
    final roadPath = Path();
    const samples = 24;
    for (int i = 0; i <= samples; i++) {
      final pt = pointAt(size, i / samples);
      if (i == 0) {
        roadPath.moveTo(pt.dx, pt.dy);
      } else {
        roadPath.lineTo(pt.dx, pt.dy);
      }
    }

    // Outer subtle border
    canvas.drawPath(
      roadPath,
      Paint()
        ..color = SafarColors.borderStrong
        ..strokeWidth = 20
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round,
    );

    // Asphalt base
    canvas.drawPath(
      roadPath,
      Paint()
        ..color = roadColor
        ..strokeWidth = 16
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round,
    );

    // Dashed centerline
    final dashPaint = Paint()
      ..color = SafarColors.textMuted.withValues(alpha: 0.45)
      ..strokeWidth = 1.6
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final metrics = roadPath.computeMetrics().toList();
    if (metrics.isNotEmpty) {
      final metric = metrics.first;
      const dashLen = 8.0;
      const gapLen = 8.0;
      double dist = -(dashPhase % (dashLen + gapLen));
      while (dist < metric.length) {
        final start = math.max(0.0, dist);
        final end = math.min(metric.length, dist + dashLen);
        if (end > start) {
          canvas.drawPath(metric.extractPath(start, end), dashPaint);
        }
        dist += dashLen + gapLen;
      }

      // Emerald active progress trail
      final activeLen = metric.length * progress.clamp(0.0, 1.0);
      if (activeLen > 1.0) {
        final trail = metric.extractPath(0, activeLen);
        canvas.drawPath(
          trail,
          Paint()
            ..color = progressColor.withValues(alpha: 0.28)
            ..strokeWidth = 9
            ..style = PaintingStyle.stroke
            ..strokeCap = StrokeCap.round,
        );
        canvas.drawPath(
          trail,
          Paint()
            ..color = progressColor
            ..strokeWidth = 3.2
            ..style = PaintingStyle.stroke
            ..strokeCap = StrokeCap.round,
        );
      }
    }

    // Numbered stop pins
    for (final stop in stops) {
      final center = pointAt(size, stop.position);
      final reached = progress >= stop.position - 0.02;
      canvas.drawCircle(
        center,
        11,
        Paint()..color = SafarColors.bgDeep,
      );
      canvas.drawCircle(
        center,
        9.5,
        Paint()
          ..color = reached
              ? stop.color
              : SafarColors.bgElevated,
      );
      canvas.drawCircle(
        center,
        9.5,
        Paint()
          ..color = stop.color
          ..strokeWidth = 1.6
          ..style = PaintingStyle.stroke,
      );

      final tp = TextPainter(
        text: TextSpan(
          text: '${stop.number}',
          style: TextStyle(
            color: reached ? const Color(0xFF042217) : SafarColors.textPrimary,
            fontSize: 10.5,
            fontWeight: FontWeight.w800,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, center - Offset(tp.width / 2, tp.height / 2));
    }
  }

  @override
  bool shouldRepaint(covariant SafariRoadPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.dashPhase != dashPhase ||
        oldDelegate.curveAmplitude != curveAmplitude ||
        oldDelegate.stops.length != stops.length;
  }
}
