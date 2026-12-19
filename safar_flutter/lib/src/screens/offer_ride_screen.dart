import 'dart:math' as math;

// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../animations/animated_ride_button.dart';
import '../animations/route_driving_animation.dart';
import '../animations/safari_road_painter.dart';
import '../data/preview_data.dart';
import '../models/safar_models.dart';
import '../services/location_service.dart';
import '../services/safar_backend_client.dart';
import '../state/safar_app_state.dart';
import '../theme/safar_theme.dart';
import '../widgets/location_picker_field.dart';
import '../widgets/route_map_canvas.dart';
import '../widgets/safar_brand.dart';
import '../widgets/safar_cards.dart';

/// Offer Ride screen supporting both Car and Bike/Two-Wheeler offers plus
/// live GPS pickup detection.
class OfferRideScreen extends StatefulWidget {
  final SafarAppState appState;

  const OfferRideScreen({super.key, required this.appState});

  @override
  State<OfferRideScreen> createState() => _OfferRideScreenState();
}

class _OfferRideScreenState extends State<OfferRideScreen> {
  late CampusStop _pickup;
  late CampusStop _destination;
  late DateTime _departureDateTime;
  int _flexibilityMinutes = 15;
  int _availableSeats = 3;
  double _maxDetourKm = 2.0;

  VehicleCategory _vehicleCategory = VehicleCategory.car;
  bool _helmetProvided = true;
  bool _publishing = false;
  String? _publishError;

  late final TextEditingController _vehicleModelController;
  late final TextEditingController _vehicleColorController;
  late final TextEditingController _vehiclePlateController;

  @override
  void initState() {
    super.initState();
    _pickup = SafarPreviewData.stops[0];
    _destination = SafarPreviewData.stops[4];
    final base = DateTime.now().add(const Duration(hours: 1));
    _departureDateTime = DateTime(
      base.year,
      base.month,
      base.day,
      base.hour,
      (base.minute ~/ 15) * 15,
    );

    final vehicle = widget.appState.profile.vehicle;
    _vehicleCategory = vehicle?.category ?? VehicleCategory.car;
    if (_vehicleCategory == VehicleCategory.bike) {
      _availableSeats = 1;
    }
    _vehicleModelController = TextEditingController(
      text: vehicle?.model ?? 'Hyundai i20 Sportz',
    );
    _vehicleColorController = TextEditingController(
      text: vehicle?.color ?? 'Graphite Grey',
    );
    _vehiclePlateController = TextEditingController(
      text: vehicle?.plateNumber ?? 'TS 09 EX 4821',
    );
  }

  @override
  void dispose() {
    _vehicleModelController.dispose();
    _vehicleColorController.dispose();
    _vehiclePlateController.dispose();
    super.dispose();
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

  void _selectCategory(VehicleCategory category) {
    setState(() {
      _vehicleCategory = category;
      if (category == VehicleCategory.bike) {
        _availableSeats = 1;
        if (_vehicleModelController.text == 'Hyundai i20 Sportz') {
          _vehicleModelController.text = 'Royal Enfield Hunter 350';
        }
      } else {
        if (_availableSeats < 2) _availableSeats = 3;
        if (_vehicleModelController.text == 'Royal Enfield Hunter 350') {
          _vehicleModelController.text = 'Hyundai i20 Sportz';
        }
      }
    });
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _departureDateTime,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 30)),
    );
    if (picked == null || !mounted) return;
    setState(() {
      _departureDateTime = DateTime(
        picked.year,
        picked.month,
        picked.day,
        _departureDateTime.hour,
        _departureDateTime.minute,
      );
    });
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_departureDateTime),
    );
    if (picked == null || !mounted) return;
    setState(() {
      _departureDateTime = DateTime(
        _departureDateTime.year,
        _departureDateTime.month,
        _departureDateTime.day,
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

  Future<void> _publishOffer() async {
    if (_pickup.id == _destination.id ||
        _pickup.name.trim().toLowerCase() ==
            _destination.name.trim().toLowerCase()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Pickup and destination must be different hubs.'),
        ),
      );
      return;
    }

    final model = _vehicleModelController.text.trim();
    final plate = _vehiclePlateController.text.trim().toUpperCase();
    if (model.length < 2 || plate.length < 4) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Enter a valid vehicle model and registration plate (4+ chars).',
          ),
        ),
      );
      return;
    }

    final isBike = _vehicleCategory == VehicleCategory.bike;
    setState(() {
      _publishing = true;
      _publishError = null;
    });

    try {
      final offer = await widget.appState.publishRideOfferBackend(
        pickup: _pickup,
        destination: _destination,
        departureTime: _departureDateTime,
        flexibilityMinutes: _flexibilityMinutes,
        seats: isBike ? 1 : _availableSeats,
        vehicle: VehicleInfo(
          backendVehicleId: widget.appState.profile.vehicle?.backendVehicleId,
          category: _vehicleCategory,
          model: model,
          color: _vehicleColorController.text.trim().isEmpty
              ? 'Graphite'
              : _vehicleColorController.text.trim(),
          plateNumber: plate,
          fuelType: 'Petrol',
          totalSeats: isBike ? 2 : (_availableSeats + 1),
          helmetProvided: isBike && _helmetProvided,
        ),
        maxDetourKm: _maxDetourKm,
      );

      if (!mounted) return;
      setState(() => _publishing = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '${_vehicleCategory.shortLabel} ride published (${offer.pickup.name} → ${offer.destination.name}).',
          ),
          action: SnackBarAction(
            label: 'My Rides',
            textColor: SafarColors.emeraldBright,
            onPressed: () => widget.appState.setTabIndex(3),
          ),
        ),
      );
      widget.appState.setTabIndex(3);
    } on SafarApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _publishing = false;
        _publishError = e.message;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _publishing = false;
        _publishError = e.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.appState,
      builder: (context, _) {
        final stopsList = widget.appState.availableStops;
        final isBike = _vehicleCategory == VehicleCategory.bike;

        final rawKm = SafarLocationService.haversineKm(
          _pickup.latitude,
          _pickup.longitude,
          _destination.latitude,
          _destination.longitude,
        );
        final distanceKm = double.parse(
          math.max(2.5, rawKm * 1.28).toStringAsFixed(1),
        );
        final durationMin = math.max(
          8,
          (distanceKm * (isBike ? 1.7 : 2.1)).round(),
        );
        final estFuel = math.max(
          isBike ? 20 : 60,
          (distanceKm * (isBike ? 4.0 : 12.0)).round(),
        );
        final effectiveSeats = isBike ? 1 : _availableSeats;
        final estPerSeat = math.max(
          isBike ? 15 : 25,
          (estFuel / (effectiveSeats + 1)).round(),
        );

        return Scaffold(
          appBar: AppBar(
            title: const Text(
              'Offer a Ride',
              style: TextStyle(fontWeight: FontWeight.w800),
            ),
            actions: const [
              Padding(
                padding: EdgeInsets.only(right: 16),
                child: Center(child: LiveBackendBadge(label: 'LIVE DB')),
              ),
            ],
          ),
          body: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SafarRouteMapCanvas(
                      stops: stopsList,
                      primaryOrigin: _pickup,
                      primaryDestination: _destination,
                      userGpsStop: widget.appState.currentLocationStop,
                      onLocatePressed: _useCurrentGps,
                      height: 185,
                      showDemandHalos: false,
                      showPreviewBadge: true,
                    ),
                    const SizedBox(height: 12),
                    RouteDrivingAnimation(
                      caption: isBike
                          ? 'TWO-WHEELER CORRIDOR PREVIEW'
                          : 'DRIVER CORRIDOR PREVIEW',
                      height: 92,
                      curveAmplitude: -8,
                      stops: [
                        RoadStopNode(
                          number: 1,
                          label: _pickup.name,
                          position: 0.08,
                        ),
                        RoadStopNode(
                          number: 2,
                          label: _destination.name,
                          position: 0.92,
                          color: SafarColors.sky,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        MetricPill(
                          icon: isBike
                              ? Icons.two_wheeler_rounded
                              : Icons.directions_car_filled_rounded,
                          label: _vehicleCategory.label,
                          color: isBike
                              ? SafarColors.sky
                              : SafarColors.emeraldBright,
                        ),
                        MetricPill(
                          icon: Icons.route_rounded,
                          label: '$distanceKm km route',
                          color: SafarColors.emeraldBright,
                        ),
                        MetricPill(
                          icon: Icons.timer_outlined,
                          label: '~$durationMin min',
                        ),
                        MetricPill(
                          icon: Icons.local_gas_station_rounded,
                          label: 'Est. ₹$estPerSeat / seat split',
                          color: SafarColors.emeraldBright,
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Pickup & Destination card with live GPS action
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
                                    'Route Corridor',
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
                                    Icons.my_location_rounded,
                                    size: 16,
                                    color: SafarColors.sky,
                                  ),
                                  label: const Text(
                                    'Use My GPS',
                                    style: TextStyle(color: SafarColors.sky),
                                  ),
                                ),
                                IconButton.outlined(
                                  tooltip: 'Swap stops',
                                  onPressed: _swapStops,
                                  icon: const Icon(Icons.swap_vert_rounded),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            SafarLocationField(
                              label: 'Pickup Hub / Hyderabad Location',
                              selected: _pickup,
                              availableStops: stopsList,
                              icon: Icons.trip_origin_rounded,
                              iconColor: SafarColors.emeraldBright,
                              onSelected: (value) =>
                                  setState(() => _pickup = value),
                            ),
                            const SizedBox(height: 12),
                            SafarLocationField(
                              label: 'Destination Hub / Hyderabad Location',
                              selected: _destination,
                              availableStops: stopsList,
                              icon: Icons.location_on_rounded,
                              iconColor: SafarColors.sky,
                              onSelected: (value) =>
                                  setState(() => _destination = value),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Vehicle Type (Car vs Bike) & Details
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Vehicle Type & Details',
                              style: TextStyle(
                                color: SafarColors.textPrimary,
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Wrap(
                              spacing: 10,
                              children: [
                                ChoiceChip(
                                  avatar: const Icon(
                                    Icons.directions_car_filled_rounded,
                                    size: 16,
                                  ),
                                  label: const Text('Car'),
                                  selected: !isBike,
                                  onSelected: (_) =>
                                      _selectCategory(VehicleCategory.car),
                                ),
                                ChoiceChip(
                                  avatar: const Icon(
                                    Icons.two_wheeler_rounded,
                                    size: 16,
                                  ),
                                  label: const Text('Bike / Two-Wheeler'),
                                  selected: isBike,
                                  onSelected: (_) =>
                                      _selectCategory(VehicleCategory.bike),
                                ),
                              ],
                            ),
                            if (isBike) ...[
                              const SizedBox(height: 8),
                              SwitchListTile(
                                contentPadding: EdgeInsets.zero,
                                title: const Text(
                                  'Spare helmet provided for pillion',
                                  style: TextStyle(fontSize: 13.5),
                                ),
                                value: _helmetProvided,
                                activeThumbColor: SafarColors.emeraldBright,
                                onChanged: (val) =>
                                    setState(() => _helmetProvided = val),
                              ),
                            ],
                            const SizedBox(height: 12),
                            TextField(
                              controller: _vehicleModelController,
                              decoration: InputDecoration(
                                labelText: isBike
                                    ? 'Bike / Scooter Model'
                                    : 'Car Model',
                                prefixIcon: Icon(
                                  isBike
                                      ? Icons.two_wheeler_rounded
                                      : Icons.directions_car_outlined,
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Expanded(
                                  child: TextField(
                                    controller: _vehicleColorController,
                                    decoration: const InputDecoration(
                                      labelText: 'Color',
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: TextField(
                                    controller: _vehiclePlateController,
                                    decoration: const InputDecoration(
                                      labelText: 'Plate Number',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Schedule & Flexibility
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Departure & Flexibility',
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
                                      Icons.calendar_today_outlined,
                                      size: 17,
                                    ),
                                    label: Text(
                                      SafarPreviewData.formatDateShort(
                                        _departureDateTime,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: OutlinedButton.icon(
                                    onPressed: _pickTime,
                                    icon: const Icon(
                                      Icons.schedule_rounded,
                                      size: 18,
                                    ),
                                    label: Text(
                                      SafarPreviewData.formatTime(
                                        _departureDateTime,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),
                            const Text(
                              'Flexible Departure Window',
                              style: TextStyle(
                                color: SafarColors.textSecondary,
                                fontSize: 12.5,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Wrap(
                              spacing: 8,
                              children: [10, 15, 30, 45].map((mins) {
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

                    // Seats & Maximum Detour
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        isBike
                                            ? 'Pillion Seat (Locked to 1)'
                                            : 'Available Seats',
                                        style: const TextStyle(
                                          color: SafarColors.textPrimary,
                                          fontSize: 15,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      Text(
                                        isBike
                                            ? 'Two-wheelers carry 1 pillion rider safely'
                                            : 'Seats open for fellow students',
                                        style: const TextStyle(
                                          color: SafarColors.textSecondary,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                IconButton.outlined(
                                  onPressed: !isBike && _availableSeats > 1
                                      ? () => setState(() => _availableSeats--)
                                      : null,
                                  icon: const Icon(Icons.remove_rounded),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                  ),
                                  child: Text(
                                    '${isBike ? 1 : _availableSeats}',
                                    style: const TextStyle(
                                      color: SafarColors.emeraldBright,
                                      fontSize: 18,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                                IconButton.outlined(
                                  onPressed: !isBike && _availableSeats < 4
                                      ? () => setState(() => _availableSeats++)
                                      : null,
                                  icon: const Icon(Icons.add_rounded),
                                ),
                              ],
                            ),
                            const Divider(height: 26),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'Maximum Allowed Detour',
                                  style: TextStyle(
                                    color: SafarColors.textPrimary,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Text(
                                  '${_maxDetourKm.toStringAsFixed(1)} km',
                                  style: const TextStyle(
                                    color: SafarColors.emeraldBright,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                            Slider(
                              value: _maxDetourKm,
                              min: 0.5,
                              max: 5.0,
                              divisions: 9,
                              activeColor: SafarColors.emerald,
                              onChanged: (v) =>
                                  setState(() => _maxDetourKm = v),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    if (_publishError != null) ...[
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
                          _publishError!,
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
                      label: isBike
                          ? 'Publish Bike Pillion Ride'
                          : 'Publish Ride Offer',
                      icon: isBike
                          ? Icons.two_wheeler_rounded
                          : Icons.rocket_launch_rounded,
                      isLoading: _publishing,
                      driveForwardOnTap: true,
                      onPressed: _publishOffer,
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
