// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../animations/animated_ride_button.dart';
import '../animations/safar_motion.dart';
import '../data/preview_data.dart';
import '../models/safar_models.dart';
import '../services/safar_backend_client.dart';
import '../state/safar_app_state.dart';
import '../theme/safar_theme.dart';
import '../widgets/location_picker_field.dart';
import '../widgets/safar_brand.dart';
import 'matching_results_screen.dart';

/// Find Ride screen supporting live GPS pickup, Car & Bike preferences,
/// departure flexibility, and passenger count.
class FindRideScreen extends StatefulWidget {
  final SafarAppState appState;

  const FindRideScreen({super.key, required this.appState});

  @override
  State<FindRideScreen> createState() => _FindRideScreenState();
}

class _FindRideScreenState extends State<FindRideScreen> {
  late CampusStop _pickup;
  late CampusStop _destination;
  late DateTime _preferredDeparture;
  int _flexibilityMinutes = 30;
  int _passengers = 1;
  VehicleCategory? _vehicleFilter;
  bool _searching = false;
  String? _searchError;

  @override
  void initState() {
    super.initState();
    _pickup = SafarPreviewData.stops[0];
    _destination = SafarPreviewData.stops[4];
    final offers = widget.appState.offers;
    final base = offers.isNotEmpty
        ? offers.first.departureTime
        : DateTime.now().add(const Duration(minutes: 45));
    _preferredDeparture = DateTime(
      base.year,
      base.month,
      base.day,
      base.hour,
      (base.minute ~/ 15) * 15,
    );
  }

  Future<void> _useCurrentGps() async {
    final result = await widget.appState.refreshUserLocation();
    if (!mounted) return;
    if (result.granted && widget.appState.currentLocationStop != null) {
      setState(() {
        _pickup = widget.appState.currentLocationStop!;
      });
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(result.message)),
    );
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _preferredDeparture,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 30)),
    );
    if (picked == null || !mounted) return;
    setState(() {
      _preferredDeparture = DateTime(
        picked.year,
        picked.month,
        picked.day,
        _preferredDeparture.hour,
        _preferredDeparture.minute,
      );
    });
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_preferredDeparture),
    );
    if (picked == null || !mounted) return;
    setState(() {
      _preferredDeparture = DateTime(
        _preferredDeparture.year,
        _preferredDeparture.month,
        _preferredDeparture.day,
        picked.hour,
        picked.minute,
      );
    });
  }

  void _swapStops() {
    setState(() {
      final temp = _pickup;
      _pickup = _destination;
      _destination = temp;
    });
  }

  Future<void> _searchRides() async {
    if (_pickup.id == _destination.id ||
        _pickup.name.trim().toLowerCase() ==
            _destination.name.trim().toLowerCase()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Choose a destination different from your pickup hub.'),
        ),
      );
      return;
    }

    final query = RideSearchQuery(
      pickup: _pickup,
      destination: _destination,
      preferredDeparture: _preferredDeparture,
      flexibilityMinutes: _flexibilityMinutes,
      passengers: _vehicleFilter == VehicleCategory.bike ? 1 : _passengers,
      vehicleFilter: _vehicleFilter,
    );

    setState(() {
      _searching = true;
      _searchError = null;
    });

    try {
      await widget.appState.searchMatchingRidesBackend(query);
      if (!mounted) return;
      setState(() => _searching = false);

      await Navigator.of(context).push(
        SafarPageRoute(
          builder: (_) => MatchingResultsScreen(
            appState: widget.appState,
            query: query,
          ),
        ),
      );
    } on SafarApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _searching = false;
        _searchError = e.message;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _searching = false;
        _searchError = e.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.appState,
      builder: (context, _) {
        final stopsList = widget.appState.availableStops;
        final bikeOnly = _vehicleFilter == VehicleCategory.bike;

        return Scaffold(
          appBar: AppBar(
            title: const Text(
              'Find a Ride',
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
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Color(0xFF102A24),
                            SafarColors.bgSurface,
                          ],
                        ),
                        border: Border.all(
                          color: SafarColors.emerald.withValues(alpha: 0.35),
                        ),
                      ),
                      child: const Row(
                        children: [
                          Icon(
                            LucideIcons.route,
                            color: SafarColors.emerald,
                            size: 24,
                          ),
                          SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Smart Direction & GPS Matching',
                                  style: TextStyle(
                                    color: SafarColors.textPrimary,
                                    fontSize: 15.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                SizedBox(height: 3),
                                Text(
                                  'Search cars or two-wheelers along your corridor from your live GPS location or campus hub.',
                                  style: TextStyle(
                                    color: SafarColors.textSecondary,
                                    fontSize: 12.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Expanded(
                                  child: Text(
                                    'Your Route',
                                    style: TextStyle(
                                      color: SafarColors.textPrimary,
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                TextButton.icon(
                                  onPressed: widget.appState.isLocating
                                      ? null
                                      : _useCurrentGps,
                                  icon: const Icon(
                                    LucideIcons.locateFixed,
                                    size: 16,
                                    color: SafarColors.emerald,
                                  ),
                                  label: const Text(
                                    'Use GPS',
                                    style: TextStyle(color: SafarColors.emerald),
                                  ),
                                ),
                                IconButton.outlined(
                                  tooltip: 'Swap pickup & destination',
                                  onPressed: _swapStops,
                                  icon: const Icon(
                                    LucideIcons.arrowUpDown,
                                    size: 16,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            SafarLocationField(
                              label: 'Pickup Location',
                              selected: _pickup,
                              availableStops: stopsList,
                              icon: LucideIcons.mapPin,
                              iconColor: SafarColors.emerald,
                              onSelected: (value) =>
                                  setState(() => _pickup = value),
                            ),
                            const SizedBox(height: 12),
                            SafarLocationField(
                              label: 'Destination Location',
                              selected: _destination,
                              availableStops: stopsList,
                              icon: LucideIcons.navigation,
                              iconColor: SafarColors.textPrimary,
                              onSelected: (value) =>
                                  setState(() => _destination = value),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Vehicle Mode Preference (Any / Car / Bike)
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Ride Mode Preference',
                              style: TextStyle(
                                color: SafarColors.textPrimary,
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                ChoiceChip(
                                  label: const Text('Any Vehicle'),
                                  selected: _vehicleFilter == null,
                                  onSelected: (_) =>
                                      setState(() => _vehicleFilter = null),
                                ),
                                ChoiceChip(
                                  avatar: const Icon(
                                    LucideIcons.car,
                                    size: 16,
                                  ),
                                  label: const Text('Car Only'),
                                  selected:
                                      _vehicleFilter == VehicleCategory.car,
                                  onSelected: (_) => setState(
                                    () => _vehicleFilter = VehicleCategory.car,
                                  ),
                                ),
                                ChoiceChip(
                                  avatar: const Icon(
                                    LucideIcons.bike,
                                    size: 16,
                                  ),
                                  label: const Text('Bike / Pillion'),
                                  selected: bikeOnly,
                                  onSelected: (_) => setState(() {
                                    _vehicleFilter = VehicleCategory.bike;
                                    _passengers = 1;
                                  }),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),

                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Preferred Departure & Flexibility',
                              style: TextStyle(
                                color: SafarColors.textPrimary,
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Expanded(
                                  child: OutlinedButton.icon(
                                    onPressed: _pickDate,
                                    icon: const Icon(
                                      LucideIcons.calendar,
                                      size: 16,
                                    ),
                                    label: Text(
                                      SafarPreviewData.formatDateShort(
                                        _preferredDeparture,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: OutlinedButton.icon(
                                    onPressed: _pickTime,
                                    icon: const Icon(
                                      LucideIcons.clock,
                                      size: 16,
                                    ),
                                    label: Text(
                                      SafarPreviewData.formatTime(
                                        _preferredDeparture,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),
                            const Text(
                              'Time Flexibility',
                              style: TextStyle(
                                color: SafarColors.textSecondary,
                                fontSize: 12.5,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Wrap(
                              spacing: 8,
                              children: [15, 30, 60].map((mins) {
                                final selected = _flexibilityMinutes == mins;
                                return ChoiceChip(
                                  label: Text('±$mins min'),
                                  selected: selected,
                                  selectedColor: SafarColors.emeraldSoft,
                                  labelStyle: TextStyle(
                                    color: selected
                                        ? SafarColors.emeraldBright
                                        : SafarColors.textSecondary,
                                  ),
                                  onSelected: (_) =>
                                      setState(() => _flexibilityMinutes = mins),
                                );
                              }).toList(),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),

                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Passengers',
                                    style: TextStyle(
                                      color: SafarColors.textPrimary,
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  Text(
                                    bikeOnly
                                        ? 'Bikes carry 1 pillion rider'
                                        : 'Seats required for this trip',
                                    style: const TextStyle(
                                      color: SafarColors.textSecondary,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton.outlined(
                              onPressed: !bikeOnly && _passengers > 1
                                  ? () => setState(() => _passengers--)
                                  : null,
                              icon: const Icon(LucideIcons.minus, size: 16),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                              ),
                              child: Text(
                                '${bikeOnly ? 1 : _passengers}',
                                style: const TextStyle(
                                  color: SafarColors.emeraldBright,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                            IconButton.outlined(
                              onPressed: !bikeOnly && _passengers < 3
                                  ? () => setState(() => _passengers++)
                                  : null,
                              icon: const Icon(LucideIcons.plus, size: 16),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    if (_searchError != null) ...[
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: SafarColors.coral.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: SafarColors.coral.withValues(alpha: 0.45),
                          ),
                        ),
                        child: Text(
                          _searchError!,
                          style: const TextStyle(
                            color: SafarColors.coral,
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],
                    AnimatedRideButton(
                      label: bikeOnly
                          ? 'Search Bike Pillion Rides'
                          : 'Search Compatible Rides',
                      icon: bikeOnly ? LucideIcons.bike : LucideIcons.car,
                      isLoading: _searching,
                      driveForwardOnTap: true,
                      onPressed: _searchRides,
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
