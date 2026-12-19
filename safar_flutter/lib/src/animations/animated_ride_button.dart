// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../theme/safar_theme.dart';
import 'safar_motion.dart';

/// Premium mobility action button with smooth hover elevation, tactile press
/// scale, loading spinner, and optional forward-driving car launch motion.
class AnimatedRideButton extends StatefulWidget {
  final String label;
  final IconData icon;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool driveForwardOnTap;

  const AnimatedRideButton({
    super.key,
    required this.label,
    required this.icon,
    required this.onPressed,
    this.isLoading = false,
    this.driveForwardOnTap = false,
  });

  @override
  State<AnimatedRideButton> createState() => _AnimatedRideButtonState();
}

class _AnimatedRideButtonState extends State<AnimatedRideButton>
    with SingleTickerProviderStateMixin {
  bool _hovered = false;
  bool _pressed = false;
  late final AnimationController _driveController;

  @override
  void initState() {
    super.initState();
    _driveController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 240),
    );
  }

  @override
  void dispose() {
    _driveController.dispose();
    super.dispose();
  }

  Future<void> _handleTap() async {
    final callback = widget.onPressed;
    if (callback == null || widget.isLoading) return;

    if (widget.driveForwardOnTap && !SafarMotion.reduceMotion(context)) {
      await _driveController.forward(from: 0);
      if (!mounted) return;
      _driveController.reset();
    }
    callback();
  }

  @override
  Widget build(BuildContext context) {
    final reduce = SafarMotion.reduceMotion(context);
    final enabled = widget.onPressed != null && !widget.isLoading;

    final scale = (!reduce && _pressed && enabled)
        ? 0.975
        : (!reduce && _hovered && enabled)
        ? 1.01
        : 1.0;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() {
        _hovered = false;
        _pressed = false;
      }),
      child: GestureDetector(
        onTapDown: (_) => setState(() => _pressed = true),
        onTapUp: (_) => setState(() => _pressed = false),
        onTapCancel: () => setState(() => _pressed = false),
        child: AnimatedScale(
          scale: scale,
          duration: reduce ? Duration.zero : SafarMotion.fast,
          curve: Curves.easeOutCubic,
          child: AnimatedContainer(
            duration: reduce ? Duration.zero : SafarMotion.fast,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              boxShadow: enabled && _hovered
                  ? [
                      BoxShadow(
                        color: SafarColors.emerald.withValues(alpha: 0.28),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ]
                  : null,
            ),
            child: FilledButton(
              onPressed: enabled ? _handleTap : null,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.max,
                children: [
                  if (widget.isLoading)
                    const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.2,
                        color: Color(0xFF032318),
                      ),
                    )
                  else
                    AnimatedBuilder(
                      animation: _driveController,
                      builder: (context, child) {
                        final shiftX =
                            Curves.easeInOut.transform(_driveController.value) *
                            14.0;
                        return Transform.translate(
                          offset: Offset(shiftX, 0),
                          child: child,
                        );
                      },
                      child: Icon(widget.icon, size: 19),
                    ),
                  const SizedBox(width: 9),
                  Flexible(
                    child: Text(
                      widget.isLoading ? 'Working...' : widget.label,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
