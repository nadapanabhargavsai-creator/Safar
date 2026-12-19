import 'dart:async';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../animations/safar_motion.dart';
import '../animations/safari_animated_car.dart';
import '../animations/safari_road_painter.dart';
import '../state/safar_app_state.dart';
import '../theme/safar_theme.dart';
import '../widgets/safar_brand.dart';
import 'auth_screen.dart';
import 'main_shell.dart';

/// Animated startup splash screen:
/// 1) A small car drives smoothly along a road.
/// 2) The SAFAR logo & tagline fade into view.
class SplashScreen extends StatefulWidget {
  final SafarAppState appState;
  final Duration splashDuration;

  const SplashScreen({
    super.key,
    required this.appState,
    this.splashDuration = const Duration(milliseconds: 2200),
  });

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _driveController;
  late final AnimationController _logoController;
  late final Animation<double> _logoFade;
  late final Animation<double> _logoScale;
  Timer? _navTimer;
  bool _initialized = false;
  String _statusText = 'Initializing route network...';

  @override
  void initState() {
    super.initState();
    _driveController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1050),
    );
    _logoController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
    );
    _logoFade = CurvedAnimation(
      parent: _logoController,
      curve: Curves.easeOut,
    );
    _logoScale = Tween<double>(begin: 0.86, end: 1.0).animate(
      CurvedAnimation(parent: _logoController, curve: Curves.easeOutBack),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) return;
    _initialized = true;

    _probeBackendQuietly();

    final reduce = SafarMotion.reduceMotion(context);
    final fastTestMode = widget.splashDuration <= const Duration(milliseconds: 150);

    if (reduce || fastTestMode) {
      _driveController.value = 1.0;
      _logoController.value = 1.0;
    } else {
      _driveController.forward().whenComplete(() {
        if (mounted) {
          _logoController.forward();
        }
      });
    }

    _navTimer = Timer(widget.splashDuration, _navigateNext);
  }

  Future<void> _probeBackendQuietly() async {
    try {
      final health = await widget.appState.backend.checkHealth();
      if (!mounted) return;
      setState(() {
        _statusText = health.databaseConnected
            ? 'Serverpod & PostgreSQL connected'
            : 'Backend reachable (preview UI ready)';
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _statusText = 'Preview mode ready • Connect Serverpod anytime';
      });
    }
  }

  void _navigateNext() {
    if (!mounted) return;
    final Widget destination = widget.appState.isAuthenticated
        ? MainShell(appState: widget.appState)
        : AuthScreen(appState: widget.appState);

    Navigator.of(context).pushReplacement(
      SafarPageRoute(builder: (_) => destination),
    );
  }

  @override
  void dispose() {
    _navTimer?.cancel();
    _driveController.dispose();
    _logoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reduce = SafarMotion.reduceMotion(context);

    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment(0, -0.25),
            radius: 1.1,
            colors: [
              Color(0xFF0E2922),
              SafarColors.bgDeep,
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Spacer(),
                FadeTransition(
                  opacity: _logoFade,
                  child: ScaleTransition(
                    scale: _logoScale,
                    child: const Column(
                      children: [
                        SafarLogoMark(size: 86),
                        SizedBox(height: 22),
                        Text(
                          'Safar.',
                          style: TextStyle(
                            color: SafarColors.textPrimary,
                            fontSize: 40,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.8,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'One Platform. Endless Connections.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: SafarColors.emeraldBright,
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 28),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 320),
                  child: SizedBox(
                    height: 64,
                    width: double.infinity,
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final size = Size(constraints.maxWidth, 64);
                        return RepaintBoundary(
                          child: AnimatedBuilder(
                            animation: _driveController,
                            builder: (context, _) {
                              final t = Curves.easeInOutCubic.transform(
                                _driveController.value,
                              );
                              final painter = SafariRoadPainter(
                                progress: t,
                                dashPhase: t * 40,
                              );
                              final pos = painter.pointAt(size, t);
                              return Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  CustomPaint(size: size, painter: painter),
                                  Positioned(
                                    left: (pos.dx - 22).clamp(
                                      0.0,
                                      constraints.maxWidth - 44,
                                    ),
                                    top: pos.dy - 26,
                                    child: SafariAnimatedCar(
                                      size: 32,
                                      isMoving:
                                          !reduce && _driveController.isAnimating,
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
                ),
                const Spacer(),
                Text(
                  _statusText,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: SafarColors.textSecondary,
                    fontSize: 12.5,
                  ),
                ),
                const SizedBox(height: 36),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
