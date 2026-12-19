// ignore: deprecated_member_use
import 'package:flutter/material.dart';

/// Shared motion tokens and helpers for SAFAR's 2D animation language.
class SafarMotion {
  const SafarMotion._();

  static const Duration fast = Duration(milliseconds: 160);
  static const Duration medium = Duration(milliseconds: 340);
  static const Duration slow = Duration(milliseconds: 650);
  static const Duration routeLoop = Duration(milliseconds: 3600);

  static const Curve standardCurve = Curves.easeOutCubic;
  static const Curve emphasisCurve = Curves.easeOutBack;

  /// Returns true when the platform or user requests reduced motion.
  static bool reduceMotion(BuildContext context) {
    final mq = MediaQuery.maybeOf(context);
    if (mq == null) return false;
    return mq.disableAnimations || mq.accessibleNavigation;
  }
}

/// Elegant fade + subtle upward slide route transition that respects reduced motion.
class SafarPageRoute<T> extends PageRouteBuilder<T> {
  SafarPageRoute({
    required WidgetBuilder builder,
    super.settings,
  }) : super(
         transitionDuration: SafarMotion.medium,
         reverseTransitionDuration: const Duration(milliseconds: 240),
         pageBuilder: (context, animation, secondaryAnimation) =>
             builder(context),
         transitionsBuilder: (context, animation, secondaryAnimation, child) {
           if (SafarMotion.reduceMotion(context)) {
             return child;
           }
           final curved = CurvedAnimation(
             parent: animation,
             curve: SafarMotion.standardCurve,
             reverseCurve: Curves.easeInCubic,
           );
           final offset = Tween<Offset>(
             begin: const Offset(0, 0.035),
             end: Offset.zero,
           ).animate(curved);

           return FadeTransition(
             opacity: curved,
             child: SlideTransition(
               position: offset,
               child: child,
             ),
           );
         },
       );
}
