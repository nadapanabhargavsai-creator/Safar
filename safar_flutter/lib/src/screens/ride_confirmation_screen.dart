// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../animations/animated_ride_button.dart';
import '../animations/ride_arrival_and_success.dart';
import '../data/preview_data.dart';
import '../models/safar_models.dart';
import '../state/safar_app_state.dart';
import '../theme/safar_theme.dart';
import '../widgets/safar_brand.dart';

/// Ride Confirmation screen shown immediately after booking a compatible seat.
class RideConfirmationScreen extends StatelessWidget {
  final SafarAppState appState;
  final JourneyRecord journey;

  const RideConfirmationScreen({
    super.key,
    required this.appState,
    required this.journey,
  });

  @override
  Widget build(BuildContext context) {
    final match = journey.match;
    final ride = match.ride;
    final isConfirmed = journey.status == JourneyStatus.upcoming;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isConfirmed ? 'Ride Confirmed' : 'Request Sent',
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: LiveBackendBadge(
                label: isConfirmed ? 'CONFIRMED' : 'PENDING DRIVER',
              ),
            ),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              const SizedBox(height: 8),
              Center(
                child: MatchSuccessAnimation(
                  size: 68,
                  title: isConfirmed
                      ? 'Your seat is reserved!'
                      : 'Join request sent to driver!',
                  subtitle: isConfirmed
                      ? 'Booking Reference • ${journey.bookingCode}'
                      : 'Reference • ${journey.bookingCode} • Awaiting driver approval',
                ),
              ),
              const SizedBox(height: 18),
              RideArrivalAnimation(
                stopLabel: match.passengerPickup.name,
              ),
              const SizedBox(height: 18),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _SummaryLine(
                        label: 'Driver & Vehicle',
                        value:
                            '${ride.driverName} • ${ride.vehicle.displaySummary}',
                      ),
                      const Divider(height: 22),
                      _SummaryLine(
                        label: 'Pickup Point',
                        value:
                            '${match.passengerPickup.name} at ${SafarPreviewData.formatTime(match.estimatedPickupTime)}',
                      ),
                      const Divider(height: 22),
                      _SummaryLine(
                        label: 'Drop-off Point',
                        value:
                            '${match.passengerDropoff.name} (ETA ${SafarPreviewData.formatTime(match.estimatedArrivalTime)})',
                      ),
                      const Divider(height: 22),
                      _SummaryLine(
                        label: 'Petrol Contribution',
                        value: '₹${match.estimatedCostContributionInr}',
                        highlight: true,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              AnimatedRideButton(
                label: 'View in My Rides',
                icon: LucideIcons.list,
                onPressed: () {
                  appState.setTabIndex(3);
                  Navigator.of(context).popUntil((route) => route.isFirst);
                },
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: () {
                  appState.setTabIndex(0);
                  Navigator.of(context).popUntil((route) => route.isFirst);
                },
                child: const Text('Back to Explore'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SummaryLine extends StatelessWidget {
  final String label;
  final String value;
  final bool highlight;

  const _SummaryLine({
    required this.label,
    required this.value,
    this.highlight = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: Text(
            label,
            style: const TextStyle(
              color: SafarColors.textSecondary,
              fontSize: 13,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          flex: 3,
          child: Text(
            value,
            textAlign: TextAlign.right,
            style: TextStyle(
              color: highlight
                  ? SafarColors.emeraldBright
                  : SafarColors.textPrimary,
              fontSize: highlight ? 17 : 13.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}
