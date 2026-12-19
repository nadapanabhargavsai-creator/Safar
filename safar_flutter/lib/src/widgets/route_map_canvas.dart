import 'dart:math' as math;

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../animations/safar_motion.dart';
import '../models/safar_models.dart';
import '../services/location_service.dart';
import '../theme/safar_theme.dart';

/// Clean, low-contrast dark Hyderabad street map (~200px default height) with:
/// - Muted roads and no extra boundary/halo clutter
/// - 3-5 key markers at overview zoom (more revealed on zoom in)
/// - Labels shown only on tap or at higher zoom levels to avoid overlap
/// - Single pulsing blue dot for the user's live GPS location
/// - One clean #22C55E accent route polyline for the selected ride
/// - Optional expand-to-fullscreen toggle
class SafarRouteMapCanvas extends StatefulWidget {
  final List<CampusStop> stops;
  final List<RideOfferPreview> activeOffers;
  final CampusStop? primaryOrigin;
  final CampusStop? primaryDestination;
  final CampusStop? passengerPickup;
  final CampusStop? passengerDropoff;
  final CampusStop? selectedStop;
  final CampusStop? userGpsStop;
  final ValueChanged<CampusStop>? onStopSelected;
  final VoidCallback? onLocatePressed;
  final double height;
  final bool showPreviewBadge;
  final bool showDemandHalos;
  final bool showExpandButton;
  final bool isFullscreen;

  const SafarRouteMapCanvas({
    super.key,
    required this.stops,
    this.activeOffers = const [],
    this.primaryOrigin,
    this.primaryDestination,
    this.passengerPickup,
    this.passengerDropoff,
    this.selectedStop,
    this.userGpsStop,
    this.onStopSelected,
    this.onLocatePressed,
    this.height = 200,
    this.showPreviewBadge = false,
    this.showDemandHalos = false,
    this.showExpandButton = true,
    this.isFullscreen = false,
  });

  @override
  State<SafarRouteMapCanvas> createState() => _SafarRouteMapCanvasState();
}

class _SafarRouteMapCanvasState extends State<SafarRouteMapCanvas>
    with SingleTickerProviderStateMixin {
  final MapController _mapController = MapController();
  late final AnimationController _pulseController;
  double _currentZoom = 11.7;
  bool _mapReady = false;
  String? _tappedLabelStopId;

  static const LatLng _hyderabadCenter = LatLng(17.4480, 78.4150);
  static const Set<String> _keyHubIds = {
    'kukatpally',
    'hitec_city',
    'gachibowli',
    'ameerpet',
  };

  /// Soft low-contrast grayscale + invert matrix so OpenStreetMap street tiles
  /// render as subtle dark `#0E1116`–`#1D232B` charcoal roads without noise.
  static const ColorFilter _mutedDarkMapFilter = ColorFilter.matrix(<double>[
    -0.28, -0.32, -0.08, 0, 235,
    -0.28, -0.32, -0.08, 0, 238,
    -0.26, -0.30, -0.08, 0, 244,
    0, 0, 0, 1, 0,
  ]);

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (SafarMotion.reduceMotion(context)) {
      _pulseController.stop();
      _pulseController.value = 0.5;
    } else if (!_pulseController.isAnimating) {
      _pulseController.repeat();
    }
  }

  @override
  void didUpdateWidget(covariant SafarRouteMapCanvas oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!_mapReady) return;

    final routeChanged =
        widget.primaryOrigin?.id != oldWidget.primaryOrigin?.id ||
        widget.primaryDestination?.id != oldWidget.primaryDestination?.id;
    if (routeChanged &&
        widget.primaryOrigin != null &&
        widget.primaryDestination != null) {
      _moveCamera(_routeMidpoint(), _routeZoom());
      return;
    }

    final newGps = widget.userGpsStop;
    final oldGps = oldWidget.userGpsStop;
    if (newGps != null &&
        (oldGps == null ||
            newGps.latitude != oldGps.latitude ||
            newGps.longitude != oldGps.longitude)) {
      if (widget.primaryOrigin == null || widget.primaryDestination == null) {
        _moveCamera(LatLng(newGps.latitude, newGps.longitude), 13.0);
        return;
      }
      final mid = _routeMidpoint();
      final distKm = SafarLocationService.haversineKm(
        newGps.latitude,
        newGps.longitude,
        mid.latitude,
        mid.longitude,
      );
      // Only auto-pan onto GPS when already near the active route corridor;
      // otherwise keep the route line visible (user can still tap Locate).
      if (distKm <= 6.0) {
        _moveCamera(LatLng(newGps.latitude, newGps.longitude), 12.6);
      }
      return;
    }

    if (widget.selectedStop != null &&
        widget.selectedStop?.id != oldWidget.selectedStop?.id) {
      _moveCamera(
        LatLng(widget.selectedStop!.latitude, widget.selectedStop!.longitude),
        math.max(_currentZoom, 13.2),
      );
    }
  }

  void _moveCamera(LatLng target, double zoom) {
    final clamped = zoom.clamp(10.0, 16.5).toDouble();
    setState(() => _currentZoom = clamped);
    try {
      _mapController.move(target, clamped);
    } catch (_) {
      // Ignore if controller is not attached yet.
    }
  }

  LatLng _routeMidpoint() {
    final a = widget.primaryOrigin!;
    final b = widget.primaryDestination!;
    return LatLng(
      (a.latitude + b.latitude) / 2,
      (a.longitude + b.longitude) / 2,
    );
  }

  double _routeZoom() {
    final a = widget.primaryOrigin;
    final b = widget.primaryDestination;
    if (a == null || b == null) return 11.8;
    final spanKm = SafarLocationService.haversineKm(
      a.latitude,
      a.longitude,
      b.latitude,
      b.longitude,
    );
    if (spanKm <= 4.0) return 13.0;
    if (spanKm <= 9.0) return 12.2;
    if (spanKm <= 16.0) return 11.5;
    return 11.0;
  }

  LatLng _initialCenter() {
    if (widget.primaryOrigin != null && widget.primaryDestination != null) {
      return _routeMidpoint();
    }
    if (widget.userGpsStop != null) {
      return LatLng(
        widget.userGpsStop!.latitude,
        widget.userGpsStop!.longitude,
      );
    }
    return _hyderabadCenter;
  }

  double _initialZoom() {
    if (widget.primaryOrigin != null && widget.primaryDestination != null) {
      return _routeZoom();
    }
    if (widget.userGpsStop != null) return 12.6;
    return 11.4;
  }

  bool get _isWidgetTest =>
      WidgetsBinding.instance.runtimeType.toString().contains('Test');

  List<CampusStop> _visibleStops() {
    final nonGps = widget.stops.where((s) => !s.isCurrentGps).toList();
    if (_currentZoom >= 13.0) {
      return nonGps;
    }

    // Keep overview clean: show 3 to 5 key markers (always including active route
    // endpoints + tapped stop, padded from primary Hyderabad hubs).
    final prioritized = <CampusStop>[];
    final seen = <String>{};

    void addStop(CampusStop? stop) {
      if (stop == null || stop.isCurrentGps) return;
      if (seen.add(stop.id)) prioritized.add(stop);
    }

    addStop(widget.selectedStop);
    addStop(widget.primaryOrigin);
    addStop(widget.primaryDestination);
    addStop(widget.passengerPickup);
    addStop(widget.passengerDropoff);

    for (final stop in nonGps) {
      if (prioritized.length >= 4) break;
      if (_keyHubIds.contains(stop.id)) {
        addStop(stop);
      }
    }

    for (final stop in nonGps) {
      if (prioritized.length >= 4) break;
      addStop(stop);
    }

    return prioritized.take(5).toList();
  }

  Future<void> _openFullscreen() async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        fullscreenDialog: true,
        builder: (ctx) => Scaffold(
          backgroundColor: SafarColors.bgDeep,
          appBar: AppBar(
            title: const Text('Map View'),
            leading: IconButton(
              tooltip: 'Collapse map',
              icon: const Icon(LucideIcons.minimize2, size: 20),
              onPressed: () => Navigator.of(ctx).pop(),
            ),
          ),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: SafarRouteMapCanvas(
                stops: widget.stops,
                activeOffers: widget.activeOffers,
                primaryOrigin: widget.primaryOrigin,
                primaryDestination: widget.primaryDestination,
                passengerPickup: widget.passengerPickup,
                passengerDropoff: widget.passengerDropoff,
                selectedStop: widget.selectedStop,
                userGpsStop: widget.userGpsStop,
                onStopSelected: widget.onStopSelected,
                onLocatePressed: widget.onLocatePressed,
                height: double.infinity,
                showExpandButton: false,
                isFullscreen: true,
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _mapController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final gps = widget.userGpsStop;

    // Draw selected ride's route as one clean line in primary accent (#22C55E).
    final routePoints = <LatLng>[];
    if (widget.passengerPickup != null && widget.passengerDropoff != null) {
      routePoints.addAll([
        LatLng(
          widget.passengerPickup!.latitude,
          widget.passengerPickup!.longitude,
        ),
        LatLng(
          widget.passengerDropoff!.latitude,
          widget.passengerDropoff!.longitude,
        ),
      ]);
    } else if (widget.primaryOrigin != null &&
        widget.primaryDestination != null) {
      routePoints.addAll([
        LatLng(
          widget.primaryOrigin!.latitude,
          widget.primaryOrigin!.longitude,
        ),
        LatLng(
          widget.primaryDestination!.latitude,
          widget.primaryDestination!.longitude,
        ),
      ]);
    }

    final polylines = <Polyline>[
      if (routePoints.length >= 2)
        Polyline(
          points: routePoints,
          color: SafarColors.emerald,
          strokeWidth: 3.5,
        ),
    ];

    final visibleStops = _visibleStops();
    final markers = <Marker>[];
    for (final stop in visibleStops) {
      final isSelected =
          widget.selectedStop?.id == stop.id || _tappedLabelStopId == stop.id;
      final isEndpoint =
          widget.primaryOrigin?.id == stop.id ||
          widget.primaryDestination?.id == stop.id ||
          widget.passengerPickup?.id == stop.id ||
          widget.passengerDropoff?.id == stop.id;

      // Prevent label overlap: show labels only on tap or at higher zoom levels.
      final showLabel = isSelected || _currentZoom >= 13.6;

      markers.add(
        Marker(
          point: LatLng(stop.latitude, stop.longitude),
          width: showLabel ? 124 : 24,
          height: showLabel ? 42 : 24,
          alignment: showLabel ? Alignment.topCenter : Alignment.center,
          child: GestureDetector(
            onTap: () {
              setState(() {
                _tappedLabelStopId =
                    _tappedLabelStopId == stop.id ? null : stop.id;
              });
              widget.onStopSelected?.call(stop);
            },
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (showLabel) ...[
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: SafarColors.bgSurface.withValues(alpha: 0.94),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: isSelected || isEndpoint
                            ? SafarColors.emerald
                            : SafarColors.borderSubtle,
                      ),
                    ),
                    child: Text(
                      stop.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: SafarColors.textPrimary,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(height: 3),
                ],
                Container(
                  width: isSelected || isEndpoint ? 11 : 9,
                  height: isSelected || isEndpoint ? 11 : 9,
                  decoration: BoxDecoration(
                    color: isSelected || isEndpoint
                        ? SafarColors.emerald
                        : SafarColors.textMuted,
                    shape: BoxShape.circle,
                    border: Border.all(color: SafarColors.bgDeep, width: 1.5),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    // Single blue dot (#3B82F6) with a soft pulse for user's GPS location.
    if (gps != null) {
      markers.add(
        Marker(
          point: LatLng(gps.latitude, gps.longitude),
          width: 36,
          height: 36,
          alignment: Alignment.center,
          child: AnimatedBuilder(
            animation: _pulseController,
            builder: (context, _) {
              final t = _pulseController.value;
              final haloSize = 18 + (t * 16);
              final haloAlpha = (1.0 - t) * 0.35;
              return Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: haloSize,
                    height: haloSize,
                    decoration: BoxDecoration(
                      color: SafarColors.userLocationBlue.withValues(
                        alpha: haloAlpha,
                      ),
                      shape: BoxShape.circle,
                    ),
                  ),
                  Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: SafarColors.userLocationBlue,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      );
    }

    return Container(
      height: widget.height,
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: SafarColors.bgSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: SafarColors.borderSubtle, width: 1),
      ),
      child: Stack(
        children: [
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: _initialCenter(),
              initialZoom: _initialZoom(),
              minZoom: 10.0,
              maxZoom: 17.0,
              backgroundColor: SafarColors.bgDeep,
              onMapReady: () {
                _mapReady = true;
                _currentZoom = _initialZoom();
              },
              onPositionChanged: (camera, _) {
                if ((camera.zoom - _currentZoom).abs() >= 0.25) {
                  setState(() => _currentZoom = camera.zoom);
                } else {
                  _currentZoom = camera.zoom;
                }
              },
            ),
            children: [
              if (!_isWidgetTest)
                TileLayer(
                  urlTemplate:
                      'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.safar.app',
                  tileBuilder: (context, tileWidget, tile) => ColorFiltered(
                    colorFilter: _mutedDarkMapFilter,
                    child: tileWidget,
                  ),
                ),
              if (polylines.isNotEmpty) PolylineLayer(polylines: polylines),
              if (markers.isNotEmpty) MarkerLayer(markers: markers),
            ],
          ),
          if (widget.showExpandButton && !widget.isFullscreen)
            Positioned(
              top: 8,
              right: 8,
              child: _MapIconAction(
                tooltip: 'Expand map',
                icon: LucideIcons.maximize2,
                onTap: _openFullscreen,
              ),
            ),
          Positioned(
            right: 8,
            bottom: 8,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (widget.onLocatePressed != null) ...[
                  _MapIconAction(
                    tooltip: 'Center on my GPS location',
                    icon: LucideIcons.locateFixed,
                    iconColor: gps != null
                        ? SafarColors.userLocationBlue
                        : SafarColors.textPrimary,
                    onTap: () {
                      if (gps != null) {
                        _moveCamera(LatLng(gps.latitude, gps.longitude), 13.5);
                      }
                      widget.onLocatePressed?.call();
                    },
                  ),
                  const SizedBox(height: 6),
                ],
                _MapIconAction(
                  tooltip: 'Zoom in',
                  icon: LucideIcons.plus,
                  onTap: () => _moveCamera(
                    _mapController.camera.center,
                    _currentZoom + 1.0,
                  ),
                ),
                const SizedBox(height: 6),
                _MapIconAction(
                  tooltip: 'Zoom out',
                  icon: LucideIcons.minus,
                  onTap: () => _moveCamera(
                    _mapController.camera.center,
                    _currentZoom - 1.0,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MapIconAction extends StatelessWidget {
  final String tooltip;
  final IconData icon;
  final Color iconColor;
  final VoidCallback onTap;

  const _MapIconAction({
    required this.tooltip,
    required this.icon,
    this.iconColor = SafarColors.textPrimary,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: SafarColors.bgSurface.withValues(alpha: 0.92),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: const BorderSide(color: SafarColors.borderSubtle),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Tooltip(
          message: tooltip,
          child: SizedBox(
            width: 36,
            height: 36,
            child: Icon(icon, size: 16, color: iconColor),
          ),
        ),
      ),
    );
  }
}
