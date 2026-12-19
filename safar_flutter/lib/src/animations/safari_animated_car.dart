import 'dart:math' as math;

// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../theme/safar_theme.dart';
import 'safar_motion.dart';

/// Lightweight native 2D vector car drawn via [CustomPainter].
///
/// Features sleek hatchback/sedan proportions, subtle headlight beam,
/// optional gentle suspension motion, and wheel spin when [isMoving] is true.
class SafariAnimatedCar extends StatefulWidget {
  final double size;
  final Color bodyColor;
  final Color accentColor;
  final bool isMoving;
  final bool showHeadlightBeam;
  final bool facingRight;

  const SafariAnimatedCar({
    super.key,
    this.size = 46,
    this.bodyColor = SafarColors.emeraldBright,
    this.accentColor = const Color(0xFF04261B),
    this.isMoving = true,
    this.showHeadlightBeam = true,
    this.facingRight = true,
  });

  @override
  State<SafariAnimatedCar> createState() => _SafariAnimatedCarState();
}

class _SafariAnimatedCarState extends State<SafariAnimatedCar>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncAnimation();
  }

  @override
  void didUpdateWidget(covariant SafariAnimatedCar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isMoving != widget.isMoving) {
      _syncAnimation();
    }
  }

  void _syncAnimation() {
    final reduce = SafarMotion.reduceMotion(context);
    if (widget.isMoving && !reduce) {
      if (!_controller.isAnimating) {
        _controller.repeat();
      }
    } else {
      _controller.stop();
      _controller.value = 0;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = widget.size * 1.45;
    final height = widget.size * 0.82;

    return RepaintBoundary(
      child: Transform(
        alignment: Alignment.center,
        transform: Matrix4.diagonal3Values(
          widget.facingRight ? 1.0 : -1.0,
          1.0,
          1.0,
        ),
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            final bounce = widget.isMoving
                ? math.sin(_controller.value * math.pi * 4) * 0.9
                : 0.0;
            return CustomPaint(
              size: Size(width, height),
              painter: _SafariCarPainter(
                wheelAngle: _controller.value * math.pi * 2,
                verticalBob: bounce,
                bodyColor: widget.bodyColor,
                accentColor: widget.accentColor,
                showHeadlightBeam: widget.showHeadlightBeam,
              ),
            );
          },
        ),
      ),
    );
  }
}

class _SafariCarPainter extends CustomPainter {
  final double wheelAngle;
  final double verticalBob;
  final Color bodyColor;
  final Color accentColor;
  final bool showHeadlightBeam;

  _SafariCarPainter({
    required this.wheelAngle,
    required this.verticalBob,
    required this.bodyColor,
    required this.accentColor,
    required this.showHeadlightBeam,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Ground shadow
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * 0.48, h * 0.90),
        width: w * 0.78,
        height: h * 0.14,
      ),
      Paint()..color = Colors.black.withValues(alpha: 0.35),
    );

    canvas.save();
    canvas.translate(0, verticalBob);

    // Optional soft headlight beam
    if (showHeadlightBeam) {
      final beamPath = Path()
        ..moveTo(w * 0.87, h * 0.54)
        ..lineTo(w * 1.18, h * 0.42)
        ..lineTo(w * 1.18, h * 0.74)
        ..lineTo(w * 0.87, h * 0.66)
        ..close();
      final beamPaint = Paint()
        ..shader = LinearGradient(
          colors: [
            SafarColors.emeraldBright.withValues(alpha: 0.32),
            SafarColors.emeraldBright.withValues(alpha: 0.0),
          ],
        ).createShader(Rect.fromLTWH(w * 0.85, h * 0.4, w * 0.35, h * 0.35));
      canvas.drawPath(beamPath, beamPaint);
    }

    // Car body silhouette
    final bodyPath = Path()
      ..moveTo(w * 0.08, h * 0.66)
      ..quadraticBezierTo(w * 0.07, h * 0.44, w * 0.16, h * 0.42)
      ..lineTo(w * 0.28, h * 0.22)
      ..quadraticBezierTo(w * 0.32, h * 0.16, w * 0.42, h * 0.16)
      ..lineTo(w * 0.61, h * 0.16)
      ..quadraticBezierTo(w * 0.69, h * 0.16, w * 0.75, h * 0.34)
      ..lineTo(w * 0.87, h * 0.41)
      ..quadraticBezierTo(w * 0.93, h * 0.44, w * 0.92, h * 0.65)
      ..quadraticBezierTo(w * 0.91, h * 0.72, w * 0.83, h * 0.72)
      ..lineTo(w * 0.15, h * 0.72)
      ..quadraticBezierTo(w * 0.08, h * 0.72, w * 0.08, h * 0.66)
      ..close();

    final bodyPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          bodyColor,
          Color.lerp(bodyColor, accentColor, 0.25) ?? bodyColor,
        ],
      ).createShader(Rect.fromLTWH(0, 0, w, h));
    canvas.drawPath(bodyPath, bodyPaint);

    // Cabin windshield & rear glass
    final cabinPath = Path()
      ..moveTo(w * 0.29, h * 0.41)
      ..lineTo(w * 0.36, h * 0.24)
      ..lineTo(w * 0.59, h * 0.24)
      ..lineTo(w * 0.68, h * 0.41)
      ..close();
    canvas.drawPath(
      cabinPath,
      Paint()..color = accentColor.withValues(alpha: 0.85),
    );

    // Headlight & taillight accents
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.84, h * 0.49, w * 0.07, h * 0.10),
        const Radius.circular(3),
      ),
      Paint()..color = Colors.white,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.09, h * 0.49, w * 0.04, h * 0.10),
        const Radius.circular(2),
      ),
      Paint()..color = SafarColors.coral,
    );

    // Wheels
    _drawWheel(canvas, Offset(w * 0.27, h * 0.72), h * 0.16);
    _drawWheel(canvas, Offset(w * 0.74, h * 0.72), h * 0.16);

    canvas.restore();
  }

  void _drawWheel(Canvas canvas, Offset center, double radius) {
    canvas.drawCircle(center, radius, Paint()..color = const Color(0xFF0A0D10));
    canvas.drawCircle(
      center,
      radius * 0.58,
      Paint()..color = SafarColors.textSecondary,
    );
    final spokePaint = Paint()
      ..color = const Color(0xFF0A0D10)
      ..strokeWidth = 1.4
      ..strokeCap = StrokeCap.round;
    final dx = math.cos(wheelAngle) * radius * 0.48;
    final dy = math.sin(wheelAngle) * radius * 0.48;
    canvas.drawLine(center - Offset(dx, dy), center + Offset(dx, dy), spokePaint);
  }

  @override
  bool shouldRepaint(covariant _SafariCarPainter oldDelegate) {
    return oldDelegate.wheelAngle != wheelAngle ||
        oldDelegate.verticalBob != verticalBob ||
        oldDelegate.bodyColor != bodyColor ||
        oldDelegate.showHeadlightBeam != showHeadlightBeam;
  }
}
