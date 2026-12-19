// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:safar_client/safar_client.dart';

import '../animations/safar_motion.dart';
import '../data/preview_data.dart';
import '../models/safar_models.dart';
import '../services/safar_backend_client.dart';
import '../state/safar_app_state.dart';
import '../theme/safar_theme.dart';
import '../widgets/safar_brand.dart';
import '../widgets/safar_cards.dart';
import 'route_details_screen.dart';

/// My Rides screen backed by live Serverpod PostgreSQL endpoints for both
/// Driver management (requests, route optimization, confirmed passengers,
/// accept/reject, complete/cancel) and Passenger tracking (pending, confirmed,
/// rejected, cancelled, and self-cancellation).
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
            .where(
              (j) =>
                  j.status == JourneyStatus.pending ||
                  (j.role == JourneyRole.driver &&
                      j.incomingRequests.any(
                        (r) => r.match.status == RideMatchStatus.pending,
                      )),
            )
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
              actions: [
                IconButton(
                  tooltip: 'Refresh journeys',
                  onPressed: appState.isLoadingJourneys
                      ? null
                      : appState.refreshMyJourneys,
                  icon: appState.isLoadingJourneys
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(LucideIcons.refreshCw, size: 18),
                ),
                const Padding(
                  padding: EdgeInsets.only(right: 16),
                  child: Center(child: LiveBackendBadge(label: 'LIVE DB')),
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
                  Tab(text: 'Requests & Pending (${pending.length})'),
                  Tab(text: 'Completed (${completed.length})'),
                  Tab(text: 'Cancelled / Rejected (${cancelled.length})'),
                ],
              ),
            ),
            body: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1080),
                child: _buildBody(
                  upcoming: upcoming,
                  pending: pending,
                  completed: completed,
                  cancelled: cancelled,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildBody({
    required List<JourneyRecord> upcoming,
    required List<JourneyRecord> pending,
    required List<JourneyRecord> completed,
    required List<JourneyRecord> cancelled,
  }) {
    if (appState.isLoadingJourneys && appState.journeys.isEmpty) {
      return ListView(
        padding: const EdgeInsets.all(16),
        children: const [SafarRideSkeletonList(count: 2)],
      );
    }

    if (appState.journeysError != null && appState.journeys.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: SafarEmptyState(
            icon: LucideIcons.cloudOff,
            title: 'Could not load My Rides',
            message: appState.journeysError!,
            actionLabel: 'Retry',
            onAction: appState.refreshMyJourneys,
          ),
        ),
      );
    }

    return TabBarView(
      children: [
        _JourneyList(
          appState: appState,
          items: upcoming,
          emptyTitle: 'No upcoming rides',
          emptyMessage:
              'Search for a compatible corridor or offer seats on your next campus trip.',
          emptyActionLabel: 'Find a Ride',
          onEmptyAction: () => appState.setTabIndex(0),
        ),
        _JourneyList(
          appState: appState,
          items: pending,
          emptyTitle: 'No pending requests',
          emptyMessage:
              'Incoming passenger requests on your driver offers or your pending seat requests appear here.',
          emptyActionLabel: 'Refresh',
          onEmptyAction: appState.refreshMyJourneys,
        ),
        _JourneyList(
          appState: appState,
          items: completed,
          emptyTitle: 'No completed trips yet',
          emptyMessage:
              'Your shared rides and petrol split history will appear here.',
          emptyActionLabel: 'Find a Ride',
          onEmptyAction: () => appState.setTabIndex(0),
        ),
        _JourneyList(
          appState: appState,
          items: cancelled,
          emptyTitle: 'No cancelled or rejected rides',
          emptyMessage:
              'Cancelled bookings, cancelled offers, and declined requests appear here.',
          emptyActionLabel: 'Find a Ride',
          onEmptyAction: () => appState.setTabIndex(0),
        ),
      ],
    );
  }
}

class _JourneyList extends StatelessWidget {
  final SafarAppState appState;
  final List<JourneyRecord> items;
  final String emptyTitle;
  final String emptyMessage;
  final String emptyActionLabel;
  final VoidCallback onEmptyAction;

  const _JourneyList({
    required this.appState,
    required this.items,
    required this.emptyTitle,
    required this.emptyMessage,
    required this.emptyActionLabel,
    required this.onEmptyAction,
  });

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return RefreshIndicator(
        onRefresh: appState.refreshMyJourneys,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 40),
            SafarEmptyState(
              icon: LucideIcons.car,
              title: emptyTitle,
              message: emptyMessage,
              actionLabel: emptyActionLabel,
              onAction: onEmptyAction,
            ),
          ],
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final useTwoColumns = constraints.maxWidth >= 820;
        if (!useTwoColumns) {
          return RefreshIndicator(
            onRefresh: appState.refreshMyJourneys,
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: items.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, index) =>
                  _JourneyCard(appState: appState, journey: items[index]),
            ),
          );
        }

        final cardWidth = (constraints.maxWidth - 48 - 16) / 2;
        return RefreshIndicator(
          onRefresh: appState.refreshMyJourneys,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(24),
            child: Wrap(
              spacing: 16,
              runSpacing: 16,
              children: items
                  .map(
                    (item) => SizedBox(
                      width: cardWidth,
                      child: _JourneyCard(appState: appState, journey: item),
                    ),
                  )
                  .toList(),
            ),
          ),
        );
      },
    );
  }
}

class _JourneyCard extends StatefulWidget {
  final SafarAppState appState;
  final JourneyRecord journey;

  const _JourneyCard({
    required this.appState,
    required this.journey,
  });

  @override
  State<_JourneyCard> createState() => _JourneyCardState();
}

class _JourneyCardState extends State<_JourneyCard> {
  bool _busy = false;

  Future<void> _runAction(
    Future<void> Function() action,
    String successMessage,
  ) async {
    setState(() => _busy = true);
    try {
      await action();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(successMessage)),
      );
    } on SafarApiException catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message)),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _openOptimizedPlanSheet() async {
    final rideId = widget.journey.backendRideId;
    if (rideId == null) return;

    setState(() => _busy = true);
    MultiPassengerPlan? plan = widget.journey.multiPassengerPlan;
    try {
      plan = await widget.appState.fetchMultiPassengerPlan(rideId) ?? plan;
    } on SafarApiException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.message)),
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }

    if (!mounted) return;

    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: SafarColors.bgSurface,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
          child: plan == null
              ? Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Optimized Multi-Passenger Route',
                      style: TextStyle(
                        color: SafarColors.textPrimary,
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'No compatible passenger requests are available to bundle onto this ride yet.',
                      style: TextStyle(
                        color: SafarColors.textSecondary,
                        fontSize: 13.5,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Align(
                      alignment: Alignment.centerRight,
                      child: FilledButton(
                        onPressed: () => Navigator.of(ctx).pop(),
                        child: const Text('Close'),
                      ),
                    ),
                  ],
                )
              : SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Expanded(
                            child: Text(
                              'Proposed Optimized Route',
                              style: TextStyle(
                                color: SafarColors.textPrimary,
                                fontSize: 17,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          CompatibilityBadge(
                            score: plan.compatibilityScore.round(),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        plan.explanation,
                        style: const TextStyle(
                          color: SafarColors.textSecondary,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          MetricPill(
                            icon: LucideIcons.route,
                            label:
                                '${plan.originalRouteDistanceKm.toStringAsFixed(1)} → ${plan.optimizedRouteDistanceKm.toStringAsFixed(1)} km',
                            color: SafarColors.emerald,
                          ),
                          MetricPill(
                            icon: LucideIcons.plusCircle,
                            label:
                                '+${plan.additionalDistanceKm.toStringAsFixed(1)} km detour',
                          ),
                          MetricPill(
                            icon: LucideIcons.clock,
                            label: '${plan.estimatedDurationMin} min',
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Pickup & Drop-off Sequence',
                        style: TextStyle(
                          color: SafarColors.textPrimary,
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      ...plan.optimizedStops.asMap().entries.map(
                        (e) => Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: Row(
                            children: [
                              CircleAvatar(
                                radius: 11,
                                backgroundColor: SafarColors.emeraldSoft,
                                child: Text(
                                  '${e.key + 1}',
                                  style: const TextStyle(
                                    color: SafarColors.emeraldBright,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  e.value,
                                  style: const TextStyle(
                                    color: SafarColors.textPrimary,
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      if (plan.costShares.isNotEmpty) ...[
                        const SizedBox(height: 12),
                        const Text(
                          'Petrol Split Shares',
                          style: TextStyle(
                            color: SafarColors.textPrimary,
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 6),
                        ...plan.costShares.map(
                          (share) => Padding(
                            padding: const EdgeInsets.only(bottom: 4),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    '${share.passengerName} (${share.pickupLocation} → ${share.destination})',
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      color: SafarColors.textSecondary,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  '₹${share.estimatedPetrolContribution.round()}',
                                  style: const TextStyle(
                                    color: SafarColors.emeraldBright,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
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

  @override
  Widget build(BuildContext context) {
    final journey = widget.journey;
    final match = journey.match;
    final ride = match.ride;
    final isDriver = journey.role == JourneyRole.driver;

    final String statusLabel;
    final Color statusColor;
    if (journey.isRejected) {
      statusLabel = 'REJECTED';
      statusColor = SafarColors.coral;
    } else {
      switch (journey.status) {
        case JourneyStatus.upcoming:
          statusLabel = isDriver ? 'ACTIVE' : 'CONFIRMED';
          statusColor = SafarColors.emeraldBright;
        case JourneyStatus.pending:
          statusLabel = 'PENDING DRIVER';
          statusColor = SafarColors.amber;
        case JourneyStatus.completed:
          statusLabel = 'COMPLETED';
          statusColor = SafarColors.sky;
        case JourneyStatus.cancelled:
          statusLabel = 'CANCELLED';
          statusColor = SafarColors.coral;
      }
    }

    final pendingIncoming = journey.incomingRequests
        .where((r) => r.match.status == RideMatchStatus.pending)
        .toList();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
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
                          statusLabel,
                          style: TextStyle(
                            color: statusColor,
                            fontSize: 10.5,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.4,
                          ),
                        ),
                      ),
                      MetricPill(
                        icon: isDriver
                            ? (ride.vehicle.isBike
                                  ? LucideIcons.bike
                                  : LucideIcons.car)
                            : LucideIcons.user,
                        label: isDriver ? 'DRIVER OFFER' : 'PASSENGER',
                      ),
                      if (isDriver && journey.status == JourneyStatus.upcoming)
                        MetricPill(
                          icon: LucideIcons.users,
                          label: '${ride.availableSeats} open',
                          color: SafarColors.emerald,
                        ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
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

            // Passenger-only status explanation or stop sequence
            if (!isDriver) ...[
              if (match.optimizedStops.isNotEmpty) ...[
                const SizedBox(height: 10),
                Text(
                  'Stops: ${match.optimizedStops.join(' → ')}',
                  style: const TextStyle(
                    color: SafarColors.textSecondary,
                    fontSize: 12,
                  ),
                ),
              ],
              if (journey.isRejected) ...[
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: SafarColors.coral.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: SafarColors.coral.withValues(alpha: 0.35),
                    ),
                  ),
                  child: const Text(
                    'This join request was declined by the driver. You can search for another compatible ride.',
                    style: TextStyle(
                      color: SafarColors.coral,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ],

            // Driver incoming passenger requests (Accept / Reject)
            if (isDriver && pendingIncoming.isNotEmpty) ...[
              const SizedBox(height: 14),
              const Text(
                'Incoming Passenger Requests',
                style: TextStyle(
                  color: SafarColors.amber,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              ...pendingIncoming.map((reqView) {
                final req = reqView.passengerRequest;
                final m = reqView.match;
                return Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: SafarColors.bgDeep,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: SafarColors.amber.withValues(alpha: 0.35),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              '${reqView.passenger.name} • ${reqView.passenger.college}',
                              style: const TextStyle(
                                color: SafarColors.textPrimary,
                                fontSize: 13.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          CompatibilityBadge(
                            score: m.compatibilityScore.round(),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${req?.pickupLocation ?? 'Pickup'} → ${req?.destination ?? 'Destination'} • '
                        '${req?.passengerCount ?? 1} seat(s) • ₹${m.estimatedCost.round()} split',
                        style: const TextStyle(
                          color: SafarColors.textSecondary,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: _busy || m.id == null
                                  ? null
                                  : () => _runAction(
                                        () => widget.appState
                                            .rejectJoinRequest(m.id!),
                                        'Rejected ${reqView.passenger.name}\'s request.',
                                      ),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: SafarColors.coral,
                                side: BorderSide(
                                  color: SafarColors.coral.withValues(
                                    alpha: 0.45,
                                  ),
                                ),
                              ),
                              child: const Text('Reject'),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: FilledButton(
                              onPressed: _busy || m.id == null
                                  ? null
                                  : () => _runAction(
                                        () => widget.appState
                                            .acceptJoinRequest(m.id!),
                                        'Accepted ${reqView.passenger.name} onto your ride.',
                                      ),
                              child: const Text('Accept'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              }),
            ],

            // Driver confirmed passengers list
            if (isDriver && journey.confirmedPassengers.isNotEmpty) ...[
              const SizedBox(height: 12),
              Text(
                'Confirmed Passengers (${journey.confirmedPassengers.length})',
                style: const TextStyle(
                  color: SafarColors.emeraldBright,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: journey.confirmedPassengers
                    .map(
                      (p) => MetricPill(
                        icon: LucideIcons.shieldCheck,
                        label: '${p.name} (${p.college})',
                        color: SafarColors.emerald,
                      ),
                    )
                    .toList(),
              ),
            ],

            const SizedBox(height: 12),
            Text(
              '₹${match.estimatedCostContributionInr} split',
              style: const TextStyle(
                color: SafarColors.emerald,
                fontSize: 15,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 4,
              runSpacing: 4,
              children: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      SafarPageRoute(
                        builder: (_) => RouteDetailsScreen(
                          appState: widget.appState,
                          match: match,
                          readOnly: true,
                        ),
                      ),
                    );
                  },
                  child: const Text('Route'),
                ),
                if (isDriver &&
                    journey.backendRideId != null &&
                    journey.status == JourneyStatus.upcoming) ...[
                  TextButton(
                    onPressed: _busy ? null : _openOptimizedPlanSheet,
                    child: const Text('Optimize'),
                  ),
                  TextButton(
                    onPressed: _busy
                        ? null
                        : () => _runAction(
                              () => widget.appState
                                  .completeDriverRide(journey.backendRideId!),
                              'Marked ride as completed.',
                            ),
                    child: const Text('Complete'),
                  ),
                  TextButton(
                    onPressed: _busy
                        ? null
                        : () => _runAction(
                              () => widget.appState
                                  .cancelDriverRide(journey.backendRideId!),
                              'Ride cancelled safely.',
                            ),
                    style: TextButton.styleFrom(
                      foregroundColor: SafarColors.coral,
                    ),
                    child: const Text('Cancel'),
                  ),
                ],
                if (!isDriver &&
                    !journey.isRejected &&
                    (journey.status == JourneyStatus.upcoming ||
                        journey.status == JourneyStatus.pending))
                  TextButton(
                    onPressed: _busy
                        ? null
                        : () => _runAction(
                              () => widget.appState
                                  .cancelPassengerJourney(journey),
                              'Your ride request was cancelled.',
                            ),
                    style: TextButton.styleFrom(
                      foregroundColor: SafarColors.coral,
                    ),
                    child: const Text('Cancel Request'),
                  ),
                if (!isDriver && journey.isRejected)
                  TextButton(
                    onPressed: () => widget.appState.setTabIndex(0),
                    child: const Text('Search Again'),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
