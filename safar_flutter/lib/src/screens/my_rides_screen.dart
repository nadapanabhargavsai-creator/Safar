// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../animations/safar_motion.dart';
import '../data/preview_data.dart';
import '../models/safar_models.dart';
import '../state/safar_app_state.dart';
import '../theme/safar_theme.dart';
import '../widgets/safar_brand.dart';
import '../widgets/safar_cards.dart';
import 'route_details_screen.dart';

/// My Rides screen organizing Upcoming, Pending, Completed, and Cancelled journeys.
class MyRidesScreen extends StatelessWidget {
  final SafarAppState appState;

  const MyRidesScreen({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: appState,
      builder: (context, _) {
        final journeys = appState.journeys;
        final upcoming = journeys
            .where((j) => j.status == JourneyStatus.upcoming)
            .toList();
        final pending = journeys
            .where((j) => j.status == JourneyStatus.pending)
            .toList();
        final completed = journeys
            .where((j) => j.status == JourneyStatus.completed)
            .toList();
        final cancelled = journeys
            .where((j) => j.status == JourneyStatus.cancelled)
            .toList();

        return DefaultTabController(
          length: 4,
          child: Scaffold(
            appBar: AppBar(
              title: const Text(
                'My Rides',
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
              actions: const [
                Padding(
                  padding: EdgeInsets.only(right: 16),
                  child: Center(child: PreviewModeBadge(label: 'UI PREVIEW')),
                ),
              ],
              bottom: TabBar(
                isScrollable: true,
                tabAlignment: TabAlignment.start,
                indicatorColor: SafarColors.emeraldBright,
                labelColor: SafarColors.emeraldBright,
                unselectedLabelColor: SafarColors.textSecondary,
                tabs: [
                  Tab(text: 'Upcoming (${upcoming.length})'),
                  Tab(text: 'Pending (${pending.length})'),
                  Tab(text: 'Completed (${completed.length})'),
                  Tab(text: 'Cancelled (${cancelled.length})'),
                ],
              ),
            ),
            body: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 720),
                child: TabBarView(
                  children: [
                    _JourneyList(
                      appState: appState,
                      items: upcoming,
                      emptyTitle: 'No upcoming rides',
                      emptyMessage:
                          'Search for a ride or offer seats along your daily campus route.',
                    ),
                    _JourneyList(
                      appState: appState,
                      items: pending,
                      emptyTitle: 'No pending requests',
                      emptyMessage:
                          'Pending seat requests awaiting driver confirmation appear here.',
                    ),
                    _JourneyList(
                      appState: appState,
                      items: completed,
                      emptyTitle: 'No completed trips yet',
                      emptyMessage:
                          'Your shared rides and petrol split history will appear here.',
                    ),
                    _JourneyList(
                      appState: appState,
                      items: cancelled,
                      emptyTitle: 'No cancelled rides',
                      emptyMessage: 'Cancelled bookings and offers appear here.',
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _JourneyList extends StatelessWidget {
  final SafarAppState appState;
  final List<JourneyRecord> items;
  final String emptyTitle;
  final String emptyMessage;

  const _JourneyList({
    required this.appState,
    required this.items,
    required this.emptyTitle,
    required this.emptyMessage,
  });

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: SafarEmptyState(
            icon: Icons.directions_car_outlined,
            title: emptyTitle,
            message: emptyMessage,
            actionLabel: 'Find a Ride',
            onAction: () => appState.setTabIndex(2),
          ),
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: items.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final item = items[index];
        return _JourneyCard(appState: appState, journey: item);
      },
    );
  }
}

class _JourneyCard extends StatelessWidget {
  final SafarAppState appState;
  final JourneyRecord journey;

  const _JourneyCard({
    required this.appState,
    required this.journey,
  });

  @override
  Widget build(BuildContext context) {
    final match = journey.match;
    final ride = match.ride;
    final isDriver = journey.role == JourneyRole.driver;

    final Color statusColor;
    switch (journey.status) {
      case JourneyStatus.upcoming:
        statusColor = SafarColors.emeraldBright;
      case JourneyStatus.pending:
        statusColor = SafarColors.amber;
      case JourneyStatus.completed:
        statusColor = SafarColors.sky;
      case JourneyStatus.cancelled:
        statusColor = SafarColors.coral;
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    journey.status.name.toUpperCase(),
                    style: TextStyle(
                      color: statusColor,
                      fontSize: 10.5,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                MetricPill(
                  icon: isDriver
                      ? Icons.directions_car_filled_rounded
                      : Icons.airline_seat_recline_normal_rounded,
                  label: isDriver ? 'DRIVER OFFER' : 'PASSENGER',
                ),
                const Spacer(),
                Text(
                  journey.bookingCode,
                  style: const TextStyle(
                    color: SafarColors.textMuted,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              '${match.passengerPickup.name} → ${match.passengerDropoff.name}',
              style: const TextStyle(
                color: SafarColors.textPrimary,
                fontSize: 15.5,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              '${SafarPreviewData.formatDateShort(match.estimatedPickupTime)} • '
              '${SafarPreviewData.formatTime(match.estimatedPickupTime)} • '
              '${ride.driverName} (${ride.vehicle.model})',
              style: const TextStyle(
                color: SafarColors.textSecondary,
                fontSize: 12.5,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Text(
                  '₹${match.estimatedCostContributionInr} split',
                  style: const TextStyle(
                    color: SafarColors.emeraldBright,
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const Spacer(),
                TextButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      SafarPageRoute(
                        builder: (_) => RouteDetailsScreen(
                          appState: appState,
                          match: match,
                        ),
                      ),
                    );
                  },
                  child: const Text('Route'),
                ),
                if (journey.status == JourneyStatus.pending)
                  TextButton(
                    onPressed: () => appState.updateJourneyStatus(
                      journey.id,
                      JourneyStatus.upcoming,
                    ),
                    child: const Text('Approve'),
                  ),
                if (journey.status == JourneyStatus.upcoming)
                  TextButton(
                    onPressed: () => appState.updateJourneyStatus(
                      journey.id,
                      JourneyStatus.completed,
                    ),
                    child: const Text('Complete'),
                  ),
                if (journey.status == JourneyStatus.upcoming ||
                    journey.status == JourneyStatus.pending)
                  TextButton(
                    onPressed: () => appState.updateJourneyStatus(
                      journey.id,
                      JourneyStatus.cancelled,
                    ),
                    style: TextButton.styleFrom(
                      foregroundColor: SafarColors.coral,
                    ),
                    child: const Text('Cancel'),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
