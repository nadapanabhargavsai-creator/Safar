// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../theme/safar_theme.dart';
import 'safar_motion.dart';
import 'safari_animated_car.dart';
import 'safari_road_painter.dart';

/// Reusable road illustration where a 2D car travels smoothly between
/// numbered pickup, waypoint, and drop-off stops.
class RouteDrivingAnimation extends StatefulWidget {
  final List<RoadStopNode> stops;
  final double height;
  final double curveAmplitude;
  final String? caption;

  const RouteDrivingAnimation({
    super.key,
    required this.stops,
    this.height = 112,
    this.curveAmplitude = -12,
    this.caption,
  });

  @override
  State<RouteDrivingAnimation> createState() => _RouteDrivingAnimationState();
}

class _RouteDrivingAnimationState extends State<RouteDrivingAnimation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: SafarMotion.routeLoop,
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (SafarMotion.reduceMotion(context)) {
      _controller.stop();
      _controller.value = 0.5;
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
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      decoration: BoxDecoration(
        color: SafarColors.bgSurface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: SafarColors.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.caption != null) ...[
            Text(
              widget.caption!,
              style: const TextStyle(
                color: SafarColors.textSecondary,
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 6),
          ],
          SizedBox(
            height: widget.height,
            width: double.infinity,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final size = Size(constraints.maxWidth, widget.height);
                return RepaintBoundary(
                  child: AnimatedBuilder(
                    animation: _controller,
                    builder: (context, _) {
                      final t = reduce ? 0.52 : _controller.value;
                      final painter = SafariRoadPainter(
                        progress: t,
                        dashPhase: t * 64,
                        curveAmplitude: widget.curveAmplitude,
                        stops: widget.stops,
                      );
                      final carPos = painter.pointAt(size, t);

                      return Stack(
                        clipBehavior: Clip.none,
                        children: [
                          CustomPaint(
                            size: size,
                            painter: painter,
                          ),
                          Positioned(
                            left: (carPos.dx - 24).clamp(
                              0.0,
                              constraints.maxWidth - 48,
                            ),
                            top: carPos.dy - 29,
                            child: SafariAnimatedCar(
                              size: 34,
                              isMoving: !reduce,
                            ),
                          ),
                          // Numbered stop labels placed cleanly below the road
                          ...widget.stops.map((stop) {
                            final pt = painter.pointAt(size, stop.position);
                            return Positioned(
                              left: (pt.dx - 44).clamp(
                                0.0,
                                constraints.maxWidth - 88,
                              ),
                              top: pt.dy + 15,
                              width: 88,
                              child: Text(
                                '${stop.number}. ${stop.label}',
                                textAlign: TextAlign.center,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: SafarColors.textSecondary,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            );
                          }),
                        ],
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
