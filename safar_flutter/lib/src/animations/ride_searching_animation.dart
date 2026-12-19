// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../theme/safar_theme.dart';
import 'safar_motion.dart';
import 'safari_animated_car.dart';
import 'safari_road_painter.dart';

/// Animated route-scanning indicator shown while searching for compatible drivers.
class RideSearchingAnimation extends StatefulWidget {
  final String title;
  final String subtitle;

  const RideSearchingAnimation({
    super.key,
    this.title = 'Scanning student corridors...',
    this.subtitle = 'Evaluating direction alignment, detours, and petrol splits',
  });

  @override
  State<RideSearchingAnimation> createState() => _RideSearchingAnimationState();
}

class _RideSearchingAnimationState extends State<RideSearchingAnimation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (SafarMotion.reduceMotion(context)) {
      _controller.stop();
      _controller.value = 0.55;
    } else if (!_controller.isAnimating) {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reduce = SafarMotion.reduceMotion(context);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: SafarColors.bgSurface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: SafarColors.emerald.withValues(alpha: 0.35),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: 86,
            width: double.infinity,
            child: LayoutBuilder(
              builder: (context, constraints) {
                return RepaintBoundary(
                  child: AnimatedBuilder(
                    animation: _controller,
                    builder: (context, _) {
                      final t = reduce ? 0.55 : _controller.value;
                      final painter = SafariRoadPainter(
                        progress: t,
                        dashPhase: t * 48,
                        curveAmplitude: -10,
                        stops: const [
                          RoadStopNode(number: 1, label: 'Pickup', position: 0.05),
                          RoadStopNode(
                            number: 2,
                            label: 'Drop',
                            position: 0.95,
                            color: SafarColors.sky,
                          ),
                        ],
                      );
                      final pos = painter.pointAt(
                        Size(constraints.maxWidth, 86),
                        t,
                      );

                      return Stack(
                        clipBehavior: Clip.none,
                        children: [
                          CustomPaint(
                            size: Size(constraints.maxWidth, 86),
                            painter: painter,
                          ),
                          Positioned(
                            left: (pos.dx - 24).clamp(
                              0.0,
                              constraints.maxWidth - 48,
                            ),
                            top: pos.dy - 28,
                            child: SafariAnimatedCar(
                              size: 34,
                              isMoving: !reduce,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          Text(
            widget.title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: SafarColors.textPrimary,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            widget.subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: SafarColors.textSecondary,
              fontSize: 12.5,
            ),
          ),
        ],
      ),
    );
  }
}
