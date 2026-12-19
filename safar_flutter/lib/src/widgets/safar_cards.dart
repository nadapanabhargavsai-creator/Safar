// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../animations/safar_motion.dart';
import '../data/preview_data.dart';
import '../models/safar_models.dart';
import '../theme/safar_theme.dart';

/// Emerald pill displaying compatibility score ("85% match").
class CompatibilityBadge extends StatelessWidget {
  final int score;

  const CompatibilityBadge({super.key, required this.score});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: SafarColors.emeraldSoft,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: SafarColors.emerald.withValues(alpha: 0.35),
        ),
      ),
      child: Text(
        '$score% match',
        style: const TextStyle(
          color: SafarColors.emerald,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

/// Compact pill used for key metadata (max 2 on ride cards).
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
    final tint = color ?? SafarColors.textMuted;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: SafarColors.bgElevated,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: SafarColors.borderSubtle),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: tint),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: tint,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Clean 3-row mobile-first Ride Card:
/// - Row 1: avatar, driver name + verified tick, rating (★ 5.0), and "85% match" badge
/// - Row 2: From → To with vertical dot-line connector (single line each, ellipsis)
/// - Row 3: departure time & vehicle on left, bold ₹price + "per seat" + Request CTA on right
/// - Max 2 visible chips (seats left & detour) + expandable Details toggle on tap.
class RideOfferCard extends StatefulWidget {
  final RideMatchPreview match;
  final VoidCallback onTap;
  final VoidCallback? onRequest;
  final String requestLabel;
  final bool showReasons;

  const RideOfferCard({
    super.key,
    required this.match,
    required this.onTap,
    this.onRequest,
    this.requestLabel = 'Request',
    this.showReasons = true,
  });

  @override
  State<RideOfferCard> createState() => _RideOfferCardState();
}

class _RideOfferCardState extends State<RideOfferCard> {
  bool _pressed = false;
  bool _detailsExpanded = false;

  @override
  Widget build(BuildContext context) {
    final match = widget.match;
    final ride = match.ride;
    final reduce = SafarMotion.reduceMotion(context);
    final vehicleSummary =
        '${ride.vehicle.shortLabel} · ${ride.availableSeats} '
        '${ride.availableSeats == 1 ? 'seat' : 'seats'} left';

    return AnimatedScale(
      scale: (!reduce && _pressed) ? 0.985 : 1.0,
      duration: reduce ? Duration.zero : const Duration(milliseconds: 160),
      curve: Curves.easeOut,
      child: Material(
        color: SafarColors.bgSurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: SafarColors.borderSubtle, width: 1),
        ),
        child: InkWell(
          onTap: widget.onTap,
          onHighlightChanged: (v) {
            if (_pressed != v) setState(() => _pressed = v);
          },
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Row 1: Avatar, Driver Name + Verified, Rating, Match Badge
                Row(
                  children: [
                    CircleAvatar(
                      radius: 18,
                      backgroundColor: SafarColors.emeraldSoft,
                      child: Text(
                        ride.driverName.isNotEmpty
                            ? ride.driverName[0].toUpperCase()
                            : 'S',
                        style: const TextStyle(
                          color: SafarColors.emerald,
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Flexible(
                                child: Text(
                                  ride.driverName,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: SafarColors.textPrimary,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              if (ride.verifiedVehicle) ...[
                                const SizedBox(width: 5),
                                const Icon(
                                  LucideIcons.badgeCheck,
                                  size: 16,
                                  color: SafarColors.emerald,
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '★ ${ride.driverRating.toStringAsFixed(1)}',
                            style: const TextStyle(
                              color: SafarColors.textMuted,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    CompatibilityBadge(score: match.compatibilityScore),
                  ],
                ),

                const SizedBox(height: 16),

                // Row 2: Route with vertical dot-line connector (single line each)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: SafarColors.emerald,
                            shape: BoxShape.circle,
                          ),
                        ),
                        Container(
                          width: 1.5,
                          height: 16,
                          margin: const EdgeInsets.symmetric(vertical: 2),
                          color: SafarColors.borderStrong,
                        ),
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: SafarColors.bgSurface,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: SafarColors.textPrimary,
                              width: 2,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            match.passengerPickup.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: SafarColors.textPrimary,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            match.passengerDropoff.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: SafarColors.textPrimary,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // Row 3: Departure time + vehicle on left; ₹price + "per seat" on right
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            SafarPreviewData.formatTime(
                              match.estimatedPickupTime,
                            ),
                            style: const TextStyle(
                              color: SafarColors.textPrimary,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            vehicleSummary,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: SafarColors.textMuted,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '₹${match.estimatedCostContributionInr}',
                          style: const TextStyle(
                            color: SafarColors.textPrimary,
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const Text(
                          'per seat',
                          style: TextStyle(
                            color: SafarColors.textMuted,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 12),
                    FilledButton(
                      onPressed: widget.onRequest ?? widget.onTap,
                      style: FilledButton.styleFrom(
                        minimumSize: const Size(84, 44),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                      ),
                      child: Text(widget.requestLabel),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // At most 2 visible chips + Details toggle
                Row(
                  children: [
                    Expanded(
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          MetricPill(
                            icon: ride.vehicle.isBike
                                ? LucideIcons.bike
                                : LucideIcons.car,
                            label: '${ride.availableSeats} left',
                            color: ride.availableSeats > 0
                                ? SafarColors.emerald
                                : SafarColors.coral,
                          ),
                          MetricPill(
                            icon: LucideIcons.route,
                            label: '+${match.detourKm} km detour',
                          ),
                        ],
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () =>
                          setState(() => _detailsExpanded = !_detailsExpanded),
                      style: TextButton.styleFrom(
                        foregroundColor: SafarColors.textMuted,
                        minimumSize: const Size(44, 44),
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                      ),
                      icon: Icon(
                        _detailsExpanded
                            ? LucideIcons.chevronUp
                            : LucideIcons.chevronDown,
                        size: 16,
                      ),
                      label: const Text(
                        'Details',
                        style: TextStyle(fontSize: 12),
                      ),
                    ),
                  ],
                ),

                if (_detailsExpanded) ...[
                  const Divider(height: 16),
                  Text(
                    '${ride.driverCollege} • ${ride.vehicle.model} (${ride.vehicle.plateNumber})',
                    style: const TextStyle(
                      color: SafarColors.textMuted,
                      fontSize: 12,
                    ),
                  ),
                  if (ride.vehicle.isBike && ride.vehicle.helmetProvided) ...[
                    const SizedBox(height: 6),
                    const Row(
                      children: [
                        Icon(
                          LucideIcons.hardHat,
                          size: 14,
                          color: SafarColors.emerald,
                        ),
                        SizedBox(width: 6),
                        Text(
                          'Helmet provided for pillion',
                          style: TextStyle(
                            color: SafarColors.textPrimary,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                  if (widget.showReasons && match.matchReasons.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    ...match.matchReasons.take(2).map(
                      (reason) => Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Row(
                          children: [
                            const Icon(
                              LucideIcons.check,
                              size: 14,
                              color: SafarColors.emerald,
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
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

extension on VehicleInfo {
  String get shortLabel => isBike ? 'Bike' : 'Car';
}

/// Pulsing dark skeleton loader matching the 3-row ride card layout.
class SafarRideSkeletonList extends StatefulWidget {
  final int count;

  const SafarRideSkeletonList({super.key, this.count = 3});

  @override
  State<SafarRideSkeletonList> createState() => _SafarRideSkeletonListState();
}

class _SafarRideSkeletonListState extends State<SafarRideSkeletonList>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (SafarMotion.reduceMotion(context)) {
      _controller.stop();
      _controller.value = 0.5;
    } else if (!_controller.isAnimating) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final tone = Color.lerp(
          SafarColors.bgElevated,
          SafarColors.borderSubtle,
          _controller.value,
        )!;
        return Column(
          children: List.generate(
            widget.count,
            (index) => Container(
              margin: EdgeInsets.only(bottom: index < widget.count - 1 ? 12 : 0),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: SafarColors.bgSurface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: SafarColors.borderSubtle),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(radius: 18, backgroundColor: tone),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _SkeletonBox(width: 120, height: 14, color: tone),
                            const SizedBox(height: 6),
                            _SkeletonBox(width: 48, height: 10, color: tone),
                          ],
                        ),
                      ),
                      _SkeletonBox(width: 72, height: 24, color: tone),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _SkeletonBox(width: 210, height: 13, color: tone),
                  const SizedBox(height: 8),
                  _SkeletonBox(width: 180, height: 13, color: tone),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      _SkeletonBox(width: 110, height: 14, color: tone),
                      const Spacer(),
                      _SkeletonBox(width: 84, height: 44, color: tone),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _SkeletonBox extends StatelessWidget {
  final double width;
  final double height;
  final Color color;

  const _SkeletonBox({
    required this.width,
    required this.height,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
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
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: SafarColors.borderSubtle),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: const BoxDecoration(
              color: SafarColors.emeraldSoft,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: SafarColors.emerald, size: 22),
          ),
          const SizedBox(height: 16),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: SafarColors.textPrimary,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: SafarColors.textMuted,
              fontSize: 14,
              height: 1.4,
            ),
          ),
          if (actionLabel != null && onAction != null) ...[
            const SizedBox(height: 16),
            FilledButton(
              onPressed: onAction,
              child: Text(actionLabel!),
            ),
          ],
        ],
      ),
    );
  }
}
