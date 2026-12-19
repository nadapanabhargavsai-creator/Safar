import 'dart:math' as math;

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../animations/safar_motion.dart';
import '../data/preview_data.dart';
import '../models/safar_models.dart';
import '../services/location_service.dart';
import '../services/safar_backend_client.dart';
import '../state/safar_app_state.dart';
import '../theme/safar_theme.dart';
import '../widgets/route_map_canvas.dart';
import '../widgets/safar_brand.dart';
import '../widgets/safar_cards.dart';
import 'ride_confirmation_screen.dart';
import 'route_details_screen.dart';

enum _RideModeFilter { all, car, bike }

/// Adaptive Explore / Home screen fitting phone, tablet, and desktop systems:
/// - Narrow/Phone (< 800px): 3-zone vertical scroll (Header -> Search/Toggle -> 200px Map + Rides)
/// - Wide Desktop/Tablet (>= 800px): Two-column layout (Search + Map left, Ride List right)
class ExploreScreen extends StatefulWidget {
  final SafarAppState appState;

  const ExploreScreen({super.key, required this.appState});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final TextEditingController _searchController = TextEditingController();
  _RideModeFilter _modeFilter = _RideModeFilter.all;
  String? _quickPick; // 'Home' | 'College' | null
  CampusStop? _selectedStop;

  @override
  void initState() {
    super.initState();
    final isTest =
        WidgetsBinding.instance.runtimeType.toString().contains('Test');
    if (!isTest && widget.appState.currentLocationStop == null) {
      Future.microtask(() {
        if (mounted) widget.appState.refreshUserLocation();
      });
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _activateGps() async {
    final res = await widget.appState.refreshUserLocation();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(res.message),
        action: !res.granted
            ? SnackBarAction(
                label: 'Pin Area',
                textColor: SafarColors.emerald,
                onPressed: _pickManualLocation,
              )
            : null,
      ),
    );
  }

  Future<void> _pickManualLocation() async {
    final chosen = await showModalBottomSheet<CampusStop>(
      context: context,
      backgroundColor: SafarColors.bgSurface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.all(16),
          children: [
            const Text(
              'Set Current Area',
              style: TextStyle(
                color: SafarColors.textPrimary,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            ...SafarPreviewData.stops.map(
              (s) => ListTile(
                minTileHeight: 48,
                leading: const Icon(
                  LucideIcons.mapPin,
                  size: 18,
                  color: SafarColors.emerald,
                ),
                title: Text(
                  s.name,
                  style: const TextStyle(fontSize: 14),
                ),
                subtitle: Text(
                  s.area,
                  style: const TextStyle(
                    fontSize: 12,
                    color: SafarColors.textMuted,
                  ),
                ),
                onTap: () => Navigator.of(ctx).pop(s),
              ),
            ),
          ],
        ),
      ),
    );
    if (chosen != null) {
      widget.appState.setManualCurrentLocation(chosen);
    }
  }

  void _toggleQuickPick(String label) {
    setState(() {
      if (_quickPick == label) {
        _quickPick = null;
        _searchController.clear();
      } else {
        _quickPick = label;
        if (label == 'Home') {
          _searchController.text = 'Kukatpally';
        } else {
          _searchController.text = 'JNTUH';
        }
      }
    });
  }

  List<RideMatchPreview> _filteredRides(List<RideOfferPreview> offers) {
    final queryText = _searchController.text.trim().toLowerCase();
    final gpsStop = widget.appState.currentLocationStop;

    CampusStop? searchedLocationStop;
    if (queryText.length >= 3) {
      final matches = SafarPreviewData.searchLocations(
        queryText,
        widget.appState.availableStops,
      );
      if (matches.isNotEmpty) {
        searchedLocationStop = matches.first;
      } else {
        searchedLocationStop = SafarPreviewData.resolveLocationInput(
          queryText,
          widget.appState.availableStops,
        );
      }
    }

    final filteredOffers = offers.where((offer) {
      if (offer.availableSeats <= 0) return false;

      if (_selectedStop != null && !_selectedStop!.isCurrentGps) {
        final touchesStop =
            offer.pickup.id == _selectedStop!.id ||
            offer.destination.id == _selectedStop!.id ||
            offer.waypoints.any((w) => w.id == _selectedStop!.id);
        if (!touchesStop) return false;
      }

      if (queryText.isNotEmpty) {
        final matchesText =
            offer.pickup.name.toLowerCase().contains(queryText) ||
            offer.pickup.area.toLowerCase().contains(queryText) ||
            offer.destination.name.toLowerCase().contains(queryText) ||
            offer.destination.area.toLowerCase().contains(queryText) ||
            offer.waypoints.any(
              (w) =>
                  w.name.toLowerCase().contains(queryText) ||
                  w.area.toLowerCase().contains(queryText),
            ) ||
            offer.driverName.toLowerCase().contains(queryText) ||
            offer.driverCollege.toLowerCase().contains(queryText) ||
            offer.vehicle.model.toLowerCase().contains(queryText) ||
            offer.vehicle.category.label.toLowerCase().contains(queryText);

        var nearSearchedStop = false;
        if (!matchesText && searchedLocationStop != null) {
          final stopsOnRide = [
            offer.pickup,
            ...offer.waypoints,
            offer.destination,
          ];
          nearSearchedStop = stopsOnRide.any(
            (s) =>
                SafarLocationService.haversineKm(
                  s.latitude,
                  s.longitude,
                  searchedLocationStop!.latitude,
                  searchedLocationStop.longitude,
                ) <=
                3.5,
          );
        }

        if (!matchesText && !nearSearchedStop) return false;
      }

      switch (_modeFilter) {
        case _RideModeFilter.all:
          return true;
        case _RideModeFilter.car:
          return !offer.vehicle.isBike;
        case _RideModeFilter.bike:
          return offer.vehicle.isBike;
      }
    }).toList();

    final referenceStop = searchedLocationStop ?? gpsStop;
    if (referenceStop != null) {
      filteredOffers.sort((a, b) {
        final distA = SafarLocationService.haversineKm(
          referenceStop.latitude,
          referenceStop.longitude,
          a.pickup.latitude,
          a.pickup.longitude,
        );
        final distB = SafarLocationService.haversineKm(
          referenceStop.latitude,
          referenceStop.longitude,
          b.pickup.latitude,
          b.pickup.longitude,
        );
        return distA.compareTo(distB);
      });
    }

    return filteredOffers.map((offer) {
      var effectivePickup = offer.pickup;
      if (referenceStop != null) {
        final corridorPoints = <CampusStop>[
          offer.pickup,
          ...offer.waypoints,
        ];
        final nearestDistKm = corridorPoints
            .map(
              (s) => SafarLocationService.haversineKm(
                referenceStop.latitude,
                referenceStop.longitude,
                s.latitude,
                s.longitude,
              ),
            )
            .reduce(math.min);
        // Only override pickup with GPS/search location when it sits tightly
        // within the driver's corridor detour budget; otherwise keep the
        // driver's hub pickup so quick Request from Explore succeeds.
        final maxCorridorOffsetKm = math.min(offer.maxDetourKm * 0.65, 1.5);
        if (nearestDistKm <= maxCorridorOffsetKm) {
          effectivePickup = referenceStop;
        }
      }

      final query = RideSearchQuery(
        pickup: effectivePickup,
        destination: offer.destination,
        preferredDeparture: offer.departureTime,
        flexibilityMinutes: offer.flexibilityMinutes,
        passengers: 1,
      );
      return SafarPreviewData.buildMatch(ride: offer, query: query);
    }).toList();
  }

  void _openRouteDetails(RideMatchPreview match) {
    Navigator.of(context).push(
      SafarPageRoute(
        builder: (_) => RouteDetailsScreen(
          appState: widget.appState,
          match: match,
        ),
      ),
    );
  }

  Future<void> _quickRequestRide(RideMatchPreview match) async {
    try {
      final record = await widget.appState.requestToJoinBackend(match);
      if (!mounted) return;
      await Navigator.of(context).push(
        SafarPageRoute(
          builder: (_) => RideConfirmationScreen(
            appState: widget.appState,
            journey: record,
          ),
        ),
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
    }
  }

  void _openStructuredSearch() {
    widget.appState.setTabIndex(2);
  }

  Widget _buildHeader(CampusStop? gpsStop) {
    return Row(
      children: [
        const SafarLogoMark(size: 32),
        const SizedBox(width: 10),
        const Text(
          'Safar',
          style: TextStyle(
            color: SafarColors.textPrimary,
            fontSize: 20,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.3,
          ),
        ),
        const Spacer(),
        Tooltip(
          message: gpsStop != null
              ? 'GPS active — tap to update'
              : 'Enable GPS location',
          child: InkWell(
            onTap: widget.appState.isLocating ? null : _activateGps,
            onLongPress: _pickManualLocation,
            borderRadius: BorderRadius.circular(22),
            child: SizedBox(
              width: 44,
              height: 44,
              child: Center(
                child: widget.appState.isLocating
                    ? const SizedBox(
                        width: 12,
                        height: 12,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: SafarColors.userLocationBlue,
                        ),
                      )
                    : Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: gpsStop != null
                              ? SafarColors.userLocationBlue
                              : SafarColors.textMuted,
                          shape: BoxShape.circle,
                          boxShadow: gpsStop != null
                              ? [
                                  BoxShadow(
                                    color: SafarColors.userLocationBlue
                                        .withValues(alpha: 0.45),
                                    blurRadius: 6,
                                  ),
                                ]
                              : null,
                        ),
                      ),
              ),
            ),
          ),
        ),
        IconButton(
          tooltip: 'Profile',
          onPressed: () => widget.appState.setTabIndex(4),
          icon: const Icon(
            LucideIcons.user,
            size: 20,
            color: SafarColors.textPrimary,
          ),
        ),
      ],
    );
  }

  Widget _buildSearchControls(int activeCommutersTotal) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: _searchController,
          onChanged: (_) {
            if (_quickPick != null) _quickPick = null;
            setState(() {});
          },
          onSubmitted: (_) => setState(() {}),
          decoration: InputDecoration(
            hintText: 'Where to?',
            prefixIcon: const Icon(LucideIcons.search, size: 18),
            suffixIcon: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (_searchController.text.isNotEmpty)
                  IconButton(
                    tooltip: 'Clear search',
                    onPressed: () {
                      _searchController.clear();
                      setState(() => _quickPick = null);
                    },
                    icon: const Icon(LucideIcons.x, size: 16),
                  ),
                IconButton(
                  tooltip: 'Filter departure, time & seats',
                  onPressed: _openStructuredSearch,
                  icon: const Icon(
                    LucideIcons.slidersHorizontal,
                    size: 18,
                    color: SafarColors.emerald,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            _QuickPickChip(
              icon: LucideIcons.home,
              label: 'Home',
              selected: _quickPick == 'Home',
              onTap: () => _toggleQuickPick('Home'),
            ),
            const SizedBox(width: 8),
            _QuickPickChip(
              icon: LucideIcons.graduationCap,
              label: 'College',
              selected: _quickPick == 'College',
              onTap: () => _toggleQuickPick('College'),
            ),
            const Spacer(),
            if (_selectedStop != null)
              TextButton.icon(
                onPressed: () => setState(() => _selectedStop = null),
                icon: const Icon(LucideIcons.x, size: 14),
                label: Text(
                  _selectedStop!.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 12),
                ),
              ),
          ],
        ),
        const SizedBox(height: 12),
        _VehicleSegmentedToggle(
          selected: _modeFilter,
          onChanged: (val) => setState(() => _modeFilter = val),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: Text(
                '$activeCommutersTotal students active nearby',
                style: const TextStyle(
                  color: SafarColors.textMuted,
                  fontSize: 12,
                ),
              ),
            ),
            if (widget.appState.isDemoMode)
              const Text(
                'DEMO MODE',
                style: TextStyle(
                  color: SafarColors.textMuted,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildMap({
    required List<RideOfferPreview> offers,
    required List<RideMatchPreview> matches,
    required CampusStop? gpsStop,
    required double height,
  }) {
    return SafarRouteMapCanvas(
      stops: widget.appState.availableStops,
      activeOffers: offers,
      primaryOrigin: matches.isNotEmpty ? matches.first.ride.pickup : null,
      primaryDestination:
          matches.isNotEmpty ? matches.first.ride.destination : null,
      selectedStop: _selectedStop,
      userGpsStop: gpsStop,
      onLocatePressed: _activateGps,
      onStopSelected: (stop) {
        setState(() {
          _selectedStop = _selectedStop?.id == stop.id ? null : stop;
        });
      },
      height: height,
      showPreviewBadge: false,
      showDemandHalos: false,
      showExpandButton: true,
    );
  }

  List<Widget> _buildRideFeedChildren(
    List<RideOfferPreview> offers,
    List<RideMatchPreview> matches,
  ) {
    if (widget.appState.isLoadingOffers && offers.isEmpty) {
      return const [SafarRideSkeletonList(count: 3)];
    }
    if (widget.appState.offersError != null && offers.isEmpty) {
      return [
        SafarEmptyState(
          icon: LucideIcons.cloudOff,
          title: 'Unable to load rides',
          message: widget.appState.offersError!,
          actionLabel: 'Retry',
          onAction: widget.appState.refreshAvailableRides,
        ),
      ];
    }
    if (offers.isEmpty) {
      return [
        SafarEmptyState(
          icon: LucideIcons.car,
          title: 'No rides yet. Offer one!',
          message: 'Be the first student on your corridor to share seats.',
          actionLabel: 'Offer a Ride',
          onAction: () => widget.appState.setTabIndex(1),
        ),
        const SizedBox(height: 8),
        Center(
          child: TextButton.icon(
            onPressed: () async {
              final messenger = ScaffoldMessenger.of(context);
              try {
                final count = await widget.appState.seedHyderabadDemoRides();
                if (!mounted) return;
                messenger.showSnackBar(
                  SnackBar(
                    content: Text('DEMO MODE: Loaded $count Hyderabad rides.'),
                  ),
                );
              } catch (e) {
                if (!mounted) return;
                messenger.showSnackBar(SnackBar(content: Text(e.toString())));
              }
            },
            icon: const Icon(LucideIcons.sparkles, size: 16),
            label: const Text(
              'Load Demo Hyderabad Rides (DEMO MODE)',
              style: TextStyle(fontSize: 12),
            ),
          ),
        ),
      ];
    }
    if (matches.isEmpty) {
      return [
        SafarEmptyState(
          icon: LucideIcons.search,
          title: 'No matching rides',
          message: 'Try clearing your search or switching back to All rides.',
          actionLabel: 'Reset Filters',
          onAction: () {
            _searchController.clear();
            setState(() {
              _modeFilter = _RideModeFilter.all;
              _quickPick = null;
              _selectedStop = null;
            });
          },
        ),
      ];
    }

    return matches
        .map(
          (match) {
            final isOwnRide = match.ride.backendDriverId != null &&
                match.ride.backendDriverId == widget.appState.currentUserId;
            final alreadyRequested =
                widget.appState.hasActiveJoinForRide(match.ride.backendRideId);
            final actionLabel = isOwnRide
                ? 'Your Ride'
                : alreadyRequested
                ? 'Requested'
                : 'Request';

            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: RideOfferCard(
                match: match,
                showReasons: true,
                requestLabel: actionLabel,
                onTap: () => _openRouteDetails(match),
                onRequest: (isOwnRide || alreadyRequested)
                    ? () => widget.appState.setTabIndex(3)
                    : () => _quickRequestRide(match),
              ),
            );
          },
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.appState,
      builder: (context, _) {
        final offers = widget.appState.offers;
        final matches = _filteredRides(offers);
        final gpsStop = widget.appState.currentLocationStop;
        final activeCommutersTotal = SafarPreviewData.stops.fold<int>(
          0,
          (sum, stop) => sum + stop.activeCommuters,
        );

        return Scaffold(
          backgroundColor: SafarColors.bgDeep,
          body: SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth >= 800;

                if (isWide) {
                  return Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 1180),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
                        child: Column(
                          children: [
                            _buildHeader(gpsStop),
                            const SizedBox(height: 16),
                            Expanded(
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    flex: 5,
                                    child: SingleChildScrollView(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.stretch,
                                        children: [
                                          _buildSearchControls(
                                            activeCommutersTotal,
                                          ),
                                          const SizedBox(height: 16),
                                          _buildMap(
                                            offers: offers,
                                            matches: matches,
                                            gpsStop: gpsStop,
                                            height: 320,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 24),
                                  Expanded(
                                    flex: 6,
                                    child: RefreshIndicator(
                                      color: SafarColors.emerald,
                                      onRefresh:
                                          widget.appState.refreshAvailableRides,
                                      child: ListView(
                                        children: _buildRideFeedChildren(
                                          offers,
                                          matches,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }

                // Mobile & Portrait Tablet (< 800px)
                return Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 680),
                    child: RefreshIndicator(
                      color: SafarColors.emerald,
                      onRefresh: widget.appState.refreshAvailableRides,
                      child: ListView(
                        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                        children: [
                          _buildHeader(gpsStop),
                          const SizedBox(height: 12),
                          _buildSearchControls(activeCommutersTotal),
                          const SizedBox(height: 16),
                          _buildMap(
                            offers: offers,
                            matches: matches,
                            gpsStop: gpsStop,
                            height: 200,
                          ),
                          const SizedBox(height: 16),
                          ..._buildRideFeedChildren(offers, matches),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}

class _QuickPickChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _QuickPickChip({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? SafarColors.emeraldSoft : SafarColors.bgSurface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: selected ? SafarColors.emerald : SafarColors.borderSubtle,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          height: 44,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 16,
                color: selected ? SafarColors.emerald : SafarColors.textMuted,
              ),
              const SizedBox(width: 8),
              Text(
                label,
                style: TextStyle(
                  color: selected
                      ? SafarColors.emerald
                      : SafarColors.textPrimary,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _VehicleSegmentedToggle extends StatelessWidget {
  final _RideModeFilter selected;
  final ValueChanged<_RideModeFilter> onChanged;

  const _VehicleSegmentedToggle({
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final reduce = SafarMotion.reduceMotion(context);
    return Container(
      height: 44,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: SafarColors.bgSurface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: SafarColors.borderSubtle),
      ),
      child: Row(
        children: [
          _SegmentButton(
            label: 'All',
            selected: selected == _RideModeFilter.all,
            reduce: reduce,
            onTap: () => onChanged(_RideModeFilter.all),
          ),
          _SegmentButton(
            label: 'Car',
            icon: LucideIcons.car,
            selected: selected == _RideModeFilter.car,
            reduce: reduce,
            onTap: () => onChanged(_RideModeFilter.car),
          ),
          _SegmentButton(
            label: 'Bike',
            icon: LucideIcons.bike,
            selected: selected == _RideModeFilter.bike,
            reduce: reduce,
            onTap: () => onChanged(_RideModeFilter.bike),
          ),
        ],
      ),
    );
  }
}

class _SegmentButton extends StatelessWidget {
  final String label;
  final IconData? icon;
  final bool selected;
  final bool reduce;
  final VoidCallback onTap;

  const _SegmentButton({
    required this.label,
    this.icon,
    required this.selected,
    required this.reduce,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: reduce ? Duration.zero : const Duration(milliseconds: 170),
          curve: Curves.easeOut,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? SafarColors.emeraldSoft : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: selected
                  ? SafarColors.emerald.withValues(alpha: 0.45)
                  : Colors.transparent,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                Icon(
                  icon,
                  size: 15,
                  color: selected ? SafarColors.emerald : SafarColors.textMuted,
                ),
                const SizedBox(width: 6),
              ],
              Text(
                label,
                style: TextStyle(
                  color: selected ? SafarColors.emerald : SafarColors.textMuted,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
