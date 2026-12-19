// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../theme/safar_theme.dart';
import 'safar_motion.dart';
import 'safari_animated_car.dart';
import 'safari_road_painter.dart';

/// Vehicle arrival animation where the car glides smoothly up to the stop
/// and settles beside the pickup marker.
class RideArrivalAnimation extends StatefulWidget {
  final String stopLabel;

  const RideArrivalAnimation({
    super.key,
    required this.stopLabel,
  });

  @override
  State<RideArrivalAnimation> createState() => _RideArrivalAnimationState();
}

class _RideArrivalAnimationState extends State<RideArrivalAnimation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _driveProgress;
  bool _arrived = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    );
    _driveProgress = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed && mounted) {
        setState(() => _arrived = true);
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (SafarMotion.reduceMotion(context)) {
      _controller.value = 1.0;
      _arrived = true;
    } else if (!_arrived && !_controller.isAnimating) {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
      decoration: BoxDecoration(
        color: SafarColors.bgSurface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: SafarColors.emerald.withValues(alpha: 0.4),
        ),
      ),
      child: Column(
        children: [
          SizedBox(
            height: 76,
            width: double.infinity,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final size = Size(constraints.maxWidth, 76);
                return RepaintBoundary(
                  child: AnimatedBuilder(
                    animation: _driveProgress,
                    builder: (context, _) {
                      final t = _driveProgress.value * 0.78;
                      final painter = SafariRoadPainter(
                        progress: t,
                        dashPhase: t * 50,
                        stops: const [
                          RoadStopNode(
                            number: 1,
                            label: 'Pickup',
                            position: 0.84,
                          ),
                        ],
                      );
                      final pos = painter.pointAt(size, t);

                      return Stack(
                        clipBehavior: Clip.none,
                        children: [
                          CustomPaint(size: size, painter: painter),
                          Positioned(
                            left: (pos.dx - 24).clamp(
                              0.0,
                              constraints.maxWidth - 48,
                            ),
                            top: pos.dy - 28,
                            child: SafariAnimatedCar(
                              size: 36,
                              isMoving: !_arrived,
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
          Text(
            _arrived
                ? 'Arriving at ${widget.stopLabel}'
                : 'Routing to ${widget.stopLabel}...',
            style: const TextStyle(
              color: SafarColors.emeraldBright,
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

/// Emerald success badge + arrival pulse used on Match Found and Confirmation.
class MatchSuccessAnimation extends StatelessWidget {
  final String title;
  final String? subtitle;
  final double size;

  const MatchSuccessAnimation({
    super.key,
    required this.title,
    this.subtitle,
    this.size = 64,
  });

  @override
  Widget build(BuildContext context) {
    final reduce = SafarMotion.reduceMotion(context);

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: reduce ? 1.0 : 0.72, end: 1.0),
      duration: reduce ? Duration.zero : const Duration(milliseconds: 480),
      curve: SafarMotion.emphasisCurve,
      builder: (context, value, child) {
        return Transform.scale(
          scale: value,
          child: Opacity(
            opacity: value.clamp(0.0, 1.0),
            child: child,
          ),
        );
      },
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              color: SafarColors.emeraldSoft,
              shape: BoxShape.circle,
              border: Border.all(
                color: SafarColors.emeraldBright,
                width: 2,
              ),
              boxShadow: [
                BoxShadow(
                  color: SafarColors.emerald.withValues(alpha: 0.28),
                  blurRadius: 16,
                ),
              ],
            ),
            child: Icon(
              Icons.check_rounded,
              color: SafarColors.emeraldBright,
              size: size * 0.54,
            ),
          ),
          const SizedBox(width: 14),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: SafarColors.textPrimary,
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    subtitle!,
                    style: const TextStyle(
                      color: SafarColors.textSecondary,
                      fontSize: 12.5,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
