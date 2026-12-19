// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../animations/safar_motion.dart';
import '../data/preview_data.dart';
import '../models/safar_models.dart';
import '../services/location_service.dart';
import '../state/safar_app_state.dart';
import '../theme/safar_theme.dart';
import '../widgets/route_map_canvas.dart';
import '../widgets/safar_brand.dart';
import '../widgets/safar_cards.dart';
import 'route_details_screen.dart';

/// Map-inspired Explore / Home screen with live GPS proximity discovery,
/// car & bike filters, simulated commuter density indicators, and bottom sheet.
class ExploreScreen extends StatefulWidget {
  final SafarAppState appState;

  const ExploreScreen({super.key, required this.appState});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedFilter = 'All';
  CampusStop? _selectedStop;

  static const List<String> _filters = [
    'All',
    'Cars',
    'Bikes',
    'Departs Soon',
    'Low Cost',
    'Verified Vehicle',
  ];

  @override
  void initState() {
    super.initState();
    // Silently request GPS if not in a widget test so live location appears automatically
    // when browser/device location permission is already granted.
    final isTest = WidgetsBinding.instance.runtimeType.toString().contains('Test');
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
                textColor: SafarColors.emeraldBright,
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
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.all(16),
          children: [
            const Text(
              'Pin Your Current Hyderabad Area',
              style: TextStyle(
                color: SafarColors.textPrimary,
                fontSize: 16,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 8),
            ...SafarPreviewData.stops.map(
              (s) => ListTile(
                leading: const Icon(
                  Icons.my_location_rounded,
                  color: SafarColors.sky,
                ),
                title: Text(s.name),
                subtitle: Text(s.area),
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

  List<RideMatchPreview> _filteredRides(List<RideOfferPreview> offers) {
    final queryText = _searchController.text.trim().toLowerCase();
    final gpsStop = widget.appState.currentLocationStop;

    // Resolve typed Hyderabad locality (e.g. "kukatpally", "madhapur", "jntu")
    // so searching any Hyderabad neighborhood finds corridors passing nearby.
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
            offer.tags.any((t) => t.toLowerCase().contains(queryText)) ||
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

      switch (_selectedFilter) {
        case 'Cars':
          return !offer.vehicle.isBike;
        case 'Bikes':
          return offer.vehicle.isBike;
        case 'Departs Soon':
          return offer.departureTime
                  .difference(DateTime.now())
                  .inMinutes <=
              90;
        case 'Low Cost':
          return offer.perSeatContributionInr <= 50;
        case 'Verified Vehicle':
          return offer.verifiedVehicle;
        default:
          return true;
      }
    }).toList();

    final referenceStop = searchedLocationStop ?? gpsStop;

    // Sort by closest pickup/corridor to searched locality or live GPS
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
      final query = RideSearchQuery(
        pickup: referenceStop ?? offer.pickup,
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
          body: SafeArea(
            child: Stack(
              children: [
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const SafarLogoMark(size: 36),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Safar.',
                                      style: TextStyle(
                                        color: SafarColors.textPrimary,
                                        fontSize: 18,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                    Text(
                                      gpsStop != null
                                          ? gpsStop.area
                                          : 'Hyderabad campus cars & bikes',
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        color: gpsStop != null
                                            ? SafarColors.sky
                                            : SafarColors.textSecondary,
                                        fontSize: 11.5,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 6),
                              IconButton.outlined(
                                tooltip: 'Pin Hyderabad Area Manually',
                                onPressed: _pickManualLocation,
                                icon: const Icon(
                                  Icons.edit_location_alt_outlined,
                                  size: 18,
                                  color: SafarColors.textSecondary,
                                ),
                              ),
                              const SizedBox(width: 6),
                              OutlinedButton.icon(
                                onPressed: widget.appState.isLocating
                                    ? null
                                    : _activateGps,
                                style: OutlinedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 8,
                                  ),
                                  side: BorderSide(
                                    color: gpsStop != null
                                        ? SafarColors.sky
                                        : SafarColors.borderStrong,
                                  ),
                                ),
                                icon: widget.appState.isLocating
                                    ? const SizedBox(
                                        width: 14,
                                        height: 14,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                        ),
                                      )
                                    : Icon(
                                        gpsStop != null
                                            ? Icons.my_location_rounded
                                            : Icons.location_searching_rounded,
                                        size: 16,
                                        color: gpsStop != null
                                            ? SafarColors.sky
                                            : SafarColors.emeraldBright,
                                      ),
                                label: Text(
                                  gpsStop != null ? 'GPS On' : 'Use GPS',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: gpsStop != null
                                        ? SafarColors.sky
                                        : SafarColors.textPrimary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          TextField(
                            controller: _searchController,
                            onChanged: (_) => setState(() {}),
                            decoration: InputDecoration(
                              hintText:
                                  'Search Kukatpally, HITEC City, JNTUH, bike...',
                              prefixIcon: const Icon(Icons.search_rounded),
                              suffixIcon: _searchController.text.isNotEmpty
                                  ? IconButton(
                                      onPressed: () {
                                        _searchController.clear();
                                        setState(() {});
                                      },
                                      icon: const Icon(Icons.close_rounded),
                                    )
                                  : null,
                            ),
                          ),
                          const SizedBox(height: 10),
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                _ActivityPill(
                                  icon: Icons.groups_rounded,
                                  label:
                                      '$activeCommutersTotal students active nearby (Preview)',
                                  highlight: true,
                                ),
                                const SizedBox(width: 8),
                                const _ActivityPill(
                                  icon: Icons.two_wheeler_rounded,
                                  label: 'Cars & Bikes supported',
                                ),
                                const SizedBox(width: 8),
                                if (_selectedStop != null)
                                  ActionChip(
                                    avatar: const Icon(
                                      Icons.close_rounded,
                                      size: 14,
                                      color: SafarColors.emeraldBright,
                                    ),
                                    label: Text(
                                      'Hub: ${_selectedStop!.name}',
                                      style: const TextStyle(
                                        color: SafarColors.emeraldBright,
                                      ),
                                    ),
                                    onPressed: () =>
                                        setState(() => _selectedStop = null),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: SafarRouteMapCanvas(
                        stops: widget.appState.availableStops,
                        activeOffers: offers,
                        primaryOrigin: matches.isNotEmpty
                            ? matches.first.ride.pickup
                            : null,
                        primaryDestination: matches.isNotEmpty
                            ? matches.first.ride.destination
                            : null,
                        selectedStop: _selectedStop,
                        userGpsStop: gpsStop,
                        onLocatePressed: _activateGps,
                        onStopSelected: (stop) {
                          setState(() {
                            _selectedStop = _selectedStop?.id == stop.id
                                ? null
                                : stop;
                          });
                        },
                        height: 245,
                      ),
                    ),
                  ],
                ),
                DraggableScrollableSheet(
                  initialChildSize: 0.44,
                  minChildSize: 0.34,
                  maxChildSize: 0.86,
                  builder: (context, scrollController) {
                    return Container(
                      decoration: const BoxDecoration(
                        color: SafarColors.bgSurface,
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(26),
                        ),
                        border: Border(
                          top: BorderSide(color: SafarColors.borderStrong),
                        ),
                      ),
                      child: ListView(
                        controller: scrollController,
                        padding: const EdgeInsets.fromLTRB(16, 10, 16, 24),
                        children: [
                          Center(
                            child: Container(
                              width: 42,
                              height: 4,
                              decoration: BoxDecoration(
                                color: SafarColors.borderStrong,
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          ),
                          const SizedBox(height: 14),
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  gpsStop != null
                                      ? '${matches.length} Rides Sorted by GPS'
                                      : '${matches.length} Available Rides Nearby',
                                  style: const TextStyle(
                                    color: SafarColors.textPrimary,
                                    fontSize: 16.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              IconButton(
                                tooltip: 'Refresh rides from Serverpod',
                                onPressed: widget.appState.isLoadingOffers
                                    ? null
                                    : widget.appState.refreshAvailableRides,
                                icon: const Icon(
                                  Icons.refresh_rounded,
                                  size: 18,
                                  color: SafarColors.emeraldBright,
                                ),
                              ),
                              const LiveBackendBadge(label: 'LIVE DB'),
                              if (widget.appState.isDemoMode) ...[
                                const SizedBox(width: 6),
                                const PreviewModeBadge(label: 'DEMO MODE'),
                              ],
                            ],
                          ),
                          const SizedBox(height: 10),
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: _filters.map((filter) {
                                final selected = _selectedFilter == filter;
                                return Padding(
                                  padding: const EdgeInsets.only(right: 8),
                                  child: ChoiceChip(
                                    label: Text(filter),
                                    selected: selected,
                                    selectedColor: SafarColors.emeraldSoft,
                                    labelStyle: TextStyle(
                                      color: selected
                                          ? SafarColors.emeraldBright
                                          : SafarColors.textSecondary,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 12,
                                    ),
                                    onSelected: (_) =>
                                        setState(() => _selectedFilter = filter),
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                          const SizedBox(height: 14),
                          if (widget.appState.isLoadingOffers && offers.isEmpty)
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 28),
                              child: Center(
                                child: Column(
                                  children: [
                                    CircularProgressIndicator(),
                                    SizedBox(height: 12),
                                    Text(
                                      'Loading active rides from Serverpod...',
                                      style: TextStyle(
                                        color: SafarColors.textSecondary,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            )
                          else if (widget.appState.offersError != null &&
                              offers.isEmpty)
                            SafarEmptyState(
                              icon: Icons.cloud_off_rounded,
                              title: 'Unable to load rides',
                              message: widget.appState.offersError!,
                              actionLabel: 'Retry',
                              onAction: widget.appState.refreshAvailableRides,
                            )
                          else if (offers.isEmpty)
                            Column(
                              children: [
                                SafarEmptyState(
                                  icon: Icons.directions_car_outlined,
                                  title: 'No active rides in database yet',
                                  message:
                                      'Offer a ride on your corridor or load clearly labelled Hyderabad DEMO MODE rides into PostgreSQL.',
                                  actionLabel: 'Offer a Ride',
                                  onAction: () => widget.appState.setTabIndex(1),
                                ),
                                const SizedBox(height: 10),
                                OutlinedButton.icon(
                                  onPressed: () async {
                                    final messenger =
                                        ScaffoldMessenger.of(context);
                                    try {
                                      final count = await widget.appState
                                          .seedHyderabadDemoRides();
                                      if (!mounted) return;
                                      messenger.showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            'DEMO MODE: Loaded $count Hyderabad Car & Bike rides in PostgreSQL.',
                                          ),
                                        ),
                                      );
                                    } catch (e) {
                                      if (!mounted) return;
                                      messenger.showSnackBar(
                                        SnackBar(content: Text(e.toString())),
                                      );
                                    }
                                  },
                                  icon: const Icon(Icons.bolt_rounded),
                                  label: const Text(
                                    'Seed Hyderabad Rides (DEMO MODE)',
                                  ),
                                ),
                              ],
                            )
                          else if (matches.isEmpty)
                            SafarEmptyState(
                              icon: Icons.search_off_rounded,
                              title: 'No matching rides for this filter',
                              message:
                                  'Try clearing your hub filter or switching to "All" rides.',
                              actionLabel: 'Reset Filters',
                              onAction: () {
                                _searchController.clear();
                                setState(() {
                                  _selectedFilter = 'All';
                                  _selectedStop = null;
                                });
                              },
                            )
                          else
                            ...matches.map(
                              (match) => Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: RideOfferCard(
                                  match: match,
                                  showReasons: false,
                                  onTap: () => _openRouteDetails(match),
                                ),
                              ),
                            ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _ActivityPill extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool highlight;

  const _ActivityPill({
    required this.icon,
    required this.label,
    this.highlight = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
      decoration: BoxDecoration(
        color: highlight ? SafarColors.emeraldSoft : SafarColors.bgSurface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: highlight
              ? SafarColors.emerald.withValues(alpha: 0.45)
              : SafarColors.borderSubtle,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 14,
            color: highlight
                ? SafarColors.emeraldBright
                : SafarColors.textSecondary,
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              color: highlight
                  ? SafarColors.emeraldBright
                  : SafarColors.textSecondary,
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
