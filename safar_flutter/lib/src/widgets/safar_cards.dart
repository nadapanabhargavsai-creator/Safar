// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../data/preview_data.dart';
import '../models/safar_models.dart';
import '../theme/safar_theme.dart';

/// Emerald pill displaying route compatibility score.
class CompatibilityBadge extends StatelessWidget {
  final int score;

  const CompatibilityBadge({super.key, required this.score});

  @override
  Widget build(BuildContext context) {
    final Color accent = score >= 85
        ? SafarColors.emeraldBright
        : score >= 70
        ? SafarColors.sky
        : SafarColors.amber;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: accent.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: accent.withValues(alpha: 0.45)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.bolt_rounded, size: 14, color: accent),
          const SizedBox(width: 4),
          Text(
            '$score% Match',
            style: TextStyle(
              color: accent,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

/// Compact metadata pill used inside ride cards and route breakdowns.
class MetricPill extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color? color;

  const MetricPill({
    super.key,
    required this.icon,
    required this.label,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final tint = color ?? SafarColors.textSecondary;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: SafarColors.bgElevated,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: SafarColors.borderSubtle),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: tint),
          const SizedBox(width: 5),
          Text(
            label,
            style: TextStyle(
              color: tint,
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

/// Reusable dark-mode card for Explore previews and Matching Results.
class RideOfferCard extends StatelessWidget {
  final RideMatchPreview match;
  final VoidCallback onTap;
  final bool showReasons;

  const RideOfferCard({
    super.key,
    required this.match,
    required this.onTap,
    this.showReasons = true,
  });

  @override
  Widget build(BuildContext context) {
    final ride = match.ride;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                SafarColors.bgSurface,
                Color(0xFF141C25),
              ],
            ),
            border: Border.all(color: SafarColors.borderSubtle),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 20,
                      backgroundColor: SafarColors.emeraldSoft,
                      child: Text(
                        ride.driverName.isNotEmpty
                            ? ride.driverName[0].toUpperCase()
                            : 'S',
                        style: const TextStyle(
                          color: SafarColors.emeraldBright,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Flexible(
                                child: Text(
                                  ride.driverName,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: SafarColors.textPrimary,
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              if (ride.verifiedVehicle) ...[
                                const SizedBox(width: 5),
                                const Icon(
                                  Icons.verified_rounded,
                                  size: 15,
                                  color: SafarColors.emeraldBright,
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${ride.vehicle.model} • ★ ${ride.driverRating.toStringAsFixed(1)} (${ride.driverTrips})',
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: SafarColors.textSecondary,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    CompatibilityBadge(score: match.compatibilityScore),
                  ],
                ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: SafarColors.bgDeep.withValues(alpha: 0.65),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: SafarColors.borderSubtle),
                  ),
                  child: Row(
                    children: [
                      Column(
                        children: [
                          const Icon(
                            Icons.trip_origin_rounded,
                            size: 14,
                            color: SafarColors.emeraldBright,
                          ),
                          Container(
                            width: 1.5,
                            height: 18,
                            color: SafarColors.borderStrong,
                          ),
                          const Icon(
                            Icons.location_on_rounded,
                            size: 15,
                            color: SafarColors.sky,
                          ),
                        ],
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              match.passengerPickup.name,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: SafarColors.textPrimary,
                                fontSize: 13.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              match.passengerDropoff.name,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: SafarColors.textPrimary,
                                fontSize: 13.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            '₹${match.estimatedCostContributionInr}',
                            style: const TextStyle(
                              color: SafarColors.emeraldBright,
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const Text(
                            'petrol split',
                            style: TextStyle(
                              color: SafarColors.textMuted,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    MetricPill(
                      icon: ride.vehicle.isBike
                          ? Icons.two_wheeler_rounded
                          : Icons.directions_car_filled_rounded,
                      label: ride.vehicle.isBike
                          ? 'Bike · Pillion'
                          : 'Car',
                      color: ride.vehicle.isBike
                          ? SafarColors.sky
                          : SafarColors.textSecondary,
                    ),
                    MetricPill(
                      icon: Icons.schedule_rounded,
                      label:
                          '${SafarPreviewData.formatTime(match.estimatedPickupTime)} → ${SafarPreviewData.formatTime(match.estimatedArrivalTime)}',
                    ),
                    MetricPill(
                      icon: Icons.airline_seat_recline_normal_rounded,
                      label: ride.vehicle.isBike
                          ? '${ride.availableSeats} pillion open'
                          : '${ride.availableSeats} seats left',
                      color: ride.availableSeats > 0
                          ? SafarColors.emeraldBright
                          : SafarColors.coral,
                    ),
                    if (ride.vehicle.isBike && ride.vehicle.helmetProvided)
                      const MetricPill(
                        icon: Icons.sports_motorsports_rounded,
                        label: 'Helmet provided',
                        color: SafarColors.emeraldBright,
                      ),
                    MetricPill(
                      icon: Icons.alt_route_rounded,
                      label: '+${match.detourKm} km detour',
                    ),
                  ],
                ),
                if (showReasons && match.matchReasons.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: SafarColors.emeraldSoft,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'WHY THIS MATCH WORKS',
                          style: TextStyle(
                            color: SafarColors.emeraldBright,
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.7,
                          ),
                        ),
                        const SizedBox(height: 4),
                        ...match.matchReasons.take(2).map(
                          (reason) => Padding(
                            padding: const EdgeInsets.only(top: 2),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.check_rounded,
                                  size: 13,
                                  color: SafarColors.emeraldBright,
                                ),
                                const SizedBox(width: 6),
                                Expanded(
                                  child: Text(
                                    reason,
                                    style: const TextStyle(
                                      color: SafarColors.textPrimary,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Clean empty-state placeholder card with action button.
class SafarEmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  const SafarEmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: SafarColors.bgSurface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: SafarColors.borderSubtle),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: const BoxDecoration(
              color: SafarColors.emeraldSoft,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: SafarColors.emeraldBright, size: 26),
          ),
          const SizedBox(height: 14),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: SafarColors.textPrimary,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: SafarColors.textSecondary,
              fontSize: 13,
              height: 1.4,
            ),
          ),
          if (actionLabel != null && onAction != null) ...[
            const SizedBox(height: 16),
            OutlinedButton(
              onPressed: onAction,
              child: Text(actionLabel!),
            ),
          ],
        ],
      ),
    );
  }
}
