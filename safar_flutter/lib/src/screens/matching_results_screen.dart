import 'dart:async';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../animations/ride_arrival_and_success.dart';
import '../animations/ride_searching_animation.dart';
import '../animations/safar_motion.dart';
import '../data/preview_data.dart';
import '../models/safar_models.dart';
import '../state/safar_app_state.dart';
import '../theme/safar_theme.dart';
import '../widgets/safar_brand.dart';
import '../widgets/safar_cards.dart';
import 'route_details_screen.dart';

/// Ranked Matching Results screen showing scanning animation, match arrival,
/// compatibility scores, and match suitability explanations.
class MatchingResultsScreen extends StatefulWidget {
  final SafarAppState appState;
  final RideSearchQuery query;
  final Duration searchScanDuration;

  const MatchingResultsScreen({
    super.key,
    required this.appState,
    required this.query,
    this.searchScanDuration = const Duration(milliseconds: 700),
  });

  @override
  State<MatchingResultsScreen> createState() => _MatchingResultsScreenState();
}

class _MatchingResultsScreenState extends State<MatchingResultsScreen> {
  bool _scanning = true;
  Timer? _scanTimer;
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;

    final reduce = SafarMotion.reduceMotion(context);
    if (reduce || widget.searchScanDuration == Duration.zero) {
      _scanning = false;
    } else {
      _scanTimer = Timer(widget.searchScanDuration, () {
        if (mounted) {
          setState(() => _scanning = false);
        }
      });
    }
  }

  @override
  void dispose() {
    _scanTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.appState,
      builder: (context, _) {
        final results = widget.appState.searchResults;

        return Scaffold(
          appBar: AppBar(
            title: const Text(
              'Matching Results',
              style: TextStyle(fontWeight: FontWeight.w800),
            ),
            actions: const [
              Padding(
                padding: EdgeInsets.only(right: 16),
                child: Center(child: LiveBackendBadge(label: 'LIVE ENGINE')),
              ),
            ],
          ),
          body: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
                children: [
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: SafarColors.bgSurface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: SafarColors.borderSubtle),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${widget.query.pickup.name} → ${widget.query.destination.name}',
                          style: const TextStyle(
                            color: SafarColors.textPrimary,
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '${SafarPreviewData.formatDateShort(widget.query.preferredDeparture)} • '
                          '${SafarPreviewData.formatTime(widget.query.preferredDeparture)} (±${widget.query.flexibilityMinutes} min) • '
                          '${widget.query.passengers} seat(s)',
                          style: const TextStyle(
                            color: SafarColors.textSecondary,
                            fontSize: 12.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  if (_scanning || widget.appState.isSearchingMatches) ...[
                    const RideSearchingAnimation(),
                    const SizedBox(height: 12),
                    const SafarRideSkeletonList(count: 2),
                  ]
                  else if (widget.appState.searchError != null)
                    SafarEmptyState(
                      icon: LucideIcons.cloudOff,
                      title: 'Could not complete ride match',
                      message: widget.appState.searchError!,
                      actionLabel: 'Retry Match',
                      onAction: widget.appState.retryLastSearch,
                    )
                  else if (results.isEmpty)
                    SafarEmptyState(
                      icon: LucideIcons.search,
                      title: 'No rides with ${widget.query.passengers} seat(s) open',
                      message:
                          'Try reducing passenger count or adjusting your departure window.',
                      actionLabel: 'Modify Search',
                      onAction: () => Navigator.of(context).pop(),
                    )
                  else ...[
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: SafarColors.bgSurface,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: SafarColors.emerald.withValues(alpha: 0.35),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          MatchSuccessAnimation(
                            size: 46,
                            title: '${results.length} Compatible Drivers Found',
                            subtitle:
                                'Top match: ${results.first.ride.driverName} (${results.first.compatibilityScore}% corridor fit)',
                          ),
                          const SizedBox(height: 12),
                          RideArrivalAnimation(
                            stopLabel: widget.query.pickup.name,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    const SafarSectionHeader(
                      title: 'Ranked Matches',
                      subtitle:
                          'Sorted by corridor heading, detour, and departure window',
                    ),
                    const SizedBox(height: 12),
                    ...results.map(
                      (match) => Padding(
                        padding: const EdgeInsets.only(bottom: 14),
                        child: RideOfferCard(
                          match: match,
                          showReasons: true,
                          onTap: () {
                            Navigator.of(context).push(
                              SafarPageRoute(
                                builder: (_) => RouteDetailsScreen(
                                  appState: widget.appState,
                                  match: match,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
