// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../theme/safar_theme.dart';

/// Signature SAFAR emblem with subtle emerald gradient glow.
class SafarLogoMark extends StatelessWidget {
  final double size;

  const SafarLogoMark({super.key, this.size = 44});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(size * 0.28),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            SafarColors.emeraldBright,
            SafarColors.emeraldDark,
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: SafarColors.emerald.withValues(alpha: 0.32),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Icon(
        Icons.alt_route_rounded,
        color: const Color(0xFF032117),
        size: size * 0.56,
      ),
    );
  }
}

/// Explicit badge indicating simulated / UI preview data prior to live ride API wiring.
class PreviewModeBadge extends StatelessWidget {
  final String label;
  final IconData icon;

  const PreviewModeBadge({
    super.key,
    this.label = 'UI PREVIEW DATA',
    this.icon = Icons.auto_awesome_outlined,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: SafarColors.bgElevated.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: SafarColors.amber.withValues(alpha: 0.45),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: SafarColors.amber),
          const SizedBox(width: 5),
          Text(
            label,
            style: const TextStyle(
              color: SafarColors.amber,
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.6,
            ),
          ),
        ],
      ),
    );
  }
}

/// Emerald badge indicating live Serverpod + PostgreSQL backend data.
class LiveBackendBadge extends StatelessWidget {
  final String label;
  final IconData icon;

  const LiveBackendBadge({
    super.key,
    this.label = 'LIVE SERVERPOD',
    this.icon = Icons.cloud_done_outlined,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: SafarColors.emeraldSoft.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: SafarColors.emeraldBright.withValues(alpha: 0.45),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: SafarColors.emeraldBright),
          const SizedBox(width: 5),
          Text(
            label,
            style: const TextStyle(
              color: SafarColors.emeraldBright,
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.6,
            ),
          ),
        ],
      ),
    );
  }
}

/// Section header with optional trailing action.
class SafarSectionHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget? trailing;

  const SafarSectionHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: SafarColors.textPrimary,
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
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
        ?trailing,
      ],
    );
  }
}
