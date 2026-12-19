// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../animations/animated_ride_button.dart';
import '../animations/route_driving_animation.dart';
import '../animations/safar_motion.dart';
import '../animations/safari_road_painter.dart';
import '../data/preview_data.dart';
import '../models/safar_models.dart';
import '../services/safar_backend_client.dart';
import '../state/safar_app_state.dart';
import '../theme/safar_theme.dart';
import '../widgets/route_map_canvas.dart';
import '../widgets/safar_brand.dart';
import '../widgets/safar_cards.dart';
import 'ride_confirmation_screen.dart';

/// Optimized Route Details screen with animated route overlap, timeline,
/// petrol-split breakdown, and real Serverpod join request confirmation.
class RouteDetailsScreen extends StatefulWidget {
  final SafarAppState appState;
  final RideMatchPreview match;
  final bool readOnly;

  const RouteDetailsScreen({
    super.key,
    required this.appState,
    required this.match,
    this.readOnly = false,
  });

  @override
  State<RouteDetailsScreen> createState() => _RouteDetailsScreenState();
}

class _RouteDetailsScreenState extends State<RouteDetailsScreen> {
  bool _submitting = false;

  Future<void> _openInGoogleMaps(BuildContext context) async {
    final match = widget.match;
    final ride = match.ride;
    final origin =
        '${match.passengerPickup.latitude},${match.passengerPickup.longitude}';
    final dest =
        '${match.passengerDropoff.latitude},${match.passengerDropoff.longitude}';
    final mode = ride.vehicle.isBike ? 'two-wheeler' : 'driving';
    final uri = Uri.parse(
      'https://www.google.com/maps/dir/?api=1&origin=$origin&destination=$dest&travelmode=$mode',
    );
    final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!launched && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open Google Maps.')),
      );
    }
  }

  Future<void> _confirmBooking(BuildContext context) async {
    setState(() => _submitting = true);
    try {
      final record = await widget.appState.requestToJoinBackend(widget.match);
      if (!context.mounted) return;
      setState(() => _submitting = false);
      await Navigator.of(context).pushReplacement(
        SafarPageRoute(
          builder: (_) => RideConfirmationScreen(
            appState: widget.appState,
            journey: record,
          ),
        ),
      );
    } on SafarApiException catch (e) {
      if (!context.mounted) return;
      setState(() => _submitting = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message)),
      );
    } catch (e) {
      if (!context.mounted) return;
      setState(() => _submitting = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final match = widget.match;
    final ride = match.ride;
    final appState = widget.appState;
    final isOwnRide = ride.backendDriverId != null &&
        ride.backendDriverId == appState.currentUserId;
    final alreadyRequested = appState.hasActiveJoinForRide(ride.backendRideId);
    final hasEnoughSeats = ride.availableSeats >= match.passengerCount;

    final canRequest = !widget.readOnly &&
        !isOwnRide &&
        !alreadyRequested &&
        hasEnoughSeats;

    final buttonLabel = widget.readOnly
        ? 'Viewing Route'
        : isOwnRide
        ? 'Your Driver Offer (Manage in My Rides)'
        : alreadyRequested
        ? 'Request Already Active'
        : hasEnoughSeats
        ? 'Request Seat (${match.passengerCount})'
        : 'Insufficient Seats';

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Optimized Route',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Center(child: LiveBackendBadge(label: 'LIVE ROUTE')),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
            children: [
              SafarRouteMapCanvas(
                stops: appState.availableStops,
                primaryOrigin: ride.pickup,
                primaryDestination: ride.destination,
                passengerPickup: match.passengerPickup,
                passengerDropoff: match.passengerDropoff,
                userGpsStop: appState.currentLocationStop,
                height: 225,
                showDemandHalos: false,
                showPreviewBadge: true,
              ),
              const SizedBox(height: 10),
              Align(
                alignment: Alignment.centerRight,
                child: OutlinedButton.icon(
                  onPressed: () => _openInGoogleMaps(context),
                  icon: const Icon(Icons.open_in_new_rounded, size: 16),
                  label: const Text('Open in Google Maps'),
                ),
              ),
              const SizedBox(height: 12),
              RouteDrivingAnimation(
                caption: 'LIVE ROUTE CORRIDOR (NUMBERED STOPS)',
                height: 102,
                stops: [
                  RoadStopNode(
                    number: 1,
                    label: ride.pickup.name,
                    position: 0.08,
                    color: SafarColors.textSecondary,
                  ),
                  RoadStopNode(
                    number: 2,
                    label: match.passengerPickup.name,
                    position: 0.48,
                    color: SafarColors.emeraldBright,
                  ),
                  RoadStopNode(
                    number: 3,
                    label: match.passengerDropoff.name,
                    position: 0.92,
                    color: SafarColors.sky,
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  CompatibilityBadge(score: match.compatibilityScore),
                  MetricPill(
                    icon: ride.vehicle.isBike
                        ? Icons.two_wheeler_rounded
                        : Icons.directions_car_filled_rounded,
                    label: ride.vehicle.isBike ? 'Bike · Pillion' : 'Car',
                    color: ride.vehicle.isBike
                        ? SafarColors.sky
                        : SafarColors.textSecondary,
                  ),
                  MetricPill(
                    icon: Icons.alt_route_rounded,
                    label: '+${match.detourKm} km detour',
                  ),
                  MetricPill(
                    icon: Icons.eco_outlined,
                    label: '${match.co2SavedKg} kg CO₂ saved',
                    color: SafarColors.emeraldBright,
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Driver & Vehicle summary
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 24,
                        backgroundColor: SafarColors.emeraldSoft,
                        child: Text(
                          ride.driverName[0].toUpperCase(),
                          style: const TextStyle(
                            color: SafarColors.emeraldBright,
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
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
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                if (ride.verifiedVehicle) ...[
                                  const SizedBox(width: 6),
                                  const Icon(
                                    Icons.verified_rounded,
                                    size: 16,
                                    color: SafarColors.emeraldBright,
                                  ),
                                ],
                              ],
                            ),
                            const SizedBox(height: 3),
                            Text(
                              '${ride.driverCollege} • ★ ${ride.driverRating.toStringAsFixed(1)} (${ride.driverTrips} trips)',
                              style: const TextStyle(
                                color: SafarColors.textSecondary,
                                fontSize: 12.5,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              ride.vehicle.displaySummary,
                              style: const TextStyle(
                                color: SafarColors.emeraldBright,
                                fontSize: 12.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),

              // Route Timeline
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Journey Timeline',
                        style: TextStyle(
                          color: SafarColors.textPrimary,
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 14),
                      _TimelineStep(
                        time: SafarPreviewData.formatTime(ride.departureTime),
                        title: 'Driver starts from ${ride.pickup.name}',
                        subtitle: ride.pickup.area,
                        color: SafarColors.textSecondary,
                      ),
                      _TimelineStep(
                        time: SafarPreviewData.formatTime(
                          match.estimatedPickupTime,
                        ),
                        title: 'Your Pickup • ${match.passengerPickup.name}',
                        subtitle: 'Estimated ${match.detourKm} km corridor deviation',
                        color: SafarColors.emeraldBright,
                        isPrimary: true,
                      ),
                      _TimelineStep(
                        time: SafarPreviewData.formatTime(
                          match.estimatedArrivalTime,
                        ),
                        title: 'Drop-off • ${match.passengerDropoff.name}',
                        subtitle: '${ride.routeDistanceKm} km shared corridor',
                        color: SafarColors.sky,
                        isLast: true,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),

              // Petrol Split Breakdown
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Petrol Expense Split',
                        style: TextStyle(
                          color: SafarColors.textPrimary,
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _CostRow(
                        label: 'Estimated total route fuel',
                        value: '₹${ride.estimatedTotalFuelInr}',
                      ),
                      const SizedBox(height: 8),
                      _CostRow(
                        label:
                            'Per-seat student contribution (${match.passengerCount} seat)',
                        value: '₹${match.estimatedCostContributionInr}',
                        highlight: true,
                      ),
                      const SizedBox(height: 8),
                      const _CostRow(
                        label: 'Platform convenience fee',
                        value: '₹0 (Student Shared)',
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
          decoration: const BoxDecoration(
            color: SafarColors.bgSurface,
            border: Border(top: BorderSide(color: SafarColors.borderSubtle)),
          ),
          child: Row(
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '₹${match.estimatedCostContributionInr}',
                    style: const TextStyle(
                      color: SafarColors.emeraldBright,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    '${ride.availableSeats} seats available',
                    style: const TextStyle(
                      color: SafarColors.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 16),
              Expanded(
                child: AnimatedRideButton(
                  label: buttonLabel,
                  icon: Icons.check_circle_outline_rounded,
                  isLoading: _submitting,
                  driveForwardOnTap: true,
                  onPressed: canRequest ? () => _confirmBooking(context) : null,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TimelineStep extends StatelessWidget {
  final String time;
  final String title;
  final String subtitle;
  final Color color;
  final bool isPrimary;
  final bool isLast;

  const _TimelineStep({
    required this.time,
    required this.title,
    required this.subtitle,
    required this.color,
    this.isPrimary = false,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 68,
            child: Text(
              time,
              style: TextStyle(
                color: isPrimary ? color : SafarColors.textSecondary,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          Column(
            children: [
              Container(
                width: 11,
                height: 11,
                margin: const EdgeInsets.only(top: 3),
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                ),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 1.5,
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    color: SafarColors.borderStrong,
                  ),
                ),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: SafarColors.textPrimary,
                      fontSize: 13.5,
                      fontWeight: isPrimary ? FontWeight.w700 : FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: SafarColors.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CostRow extends StatelessWidget {
  final String label;
  final String value;
  final bool highlight;

  const _CostRow({
    required this.label,
    required this.value,
    this.highlight = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              color: highlight
                  ? SafarColors.textPrimary
                  : SafarColors.textSecondary,
              fontSize: 13.5,
              fontWeight: highlight ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            color: highlight
                ? SafarColors.emeraldBright
                : SafarColors.textPrimary,
            fontSize: highlight ? 17 : 14,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}
