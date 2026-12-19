import 'dart:math' as math;

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../animations/safar_motion.dart';
import '../models/safar_models.dart';
import '../theme/safar_theme.dart';
import 'safar_brand.dart';

/// Interactive dark-mode Hyderabad street map powered by `flutter_map`.
///
/// Renders real Hyderabad street tiles (CartoDB Dark Matter with OpenStreetMap
/// fallback), active carpool route polylines, pulsing commuter density halos,
/// an animated vehicle marker, and the user's live GPS location dot.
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
    this.height = 250,
    this.showPreviewBadge = true,
    this.showDemandHalos = true,
  });

  @override
  State<SafarRouteMapCanvas> createState() => _SafarRouteMapCanvasState();
}

class _SafarRouteMapCanvasState extends State<SafarRouteMapCanvas>
    with SingleTickerProviderStateMixin {
  final MapController _mapController = MapController();
  late final AnimationController _animController;
  double _currentZoom = 11.7;
  bool _mapReady = false;

  static const LatLng _hyderabadCenter = LatLng(17.4480, 78.4250);

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (SafarMotion.reduceMotion(context)) {
      _animController.stop();
      _animController.value = 0.5;
    } else if (!_animController.isAnimating) {
      _animController.repeat();
    }
  }

  @override
  void didUpdateWidget(covariant SafarRouteMapCanvas oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!_mapReady) return;

    // Auto-center when user activates or updates GPS location
    final newGps = widget.userGpsStop;
    final oldGps = oldWidget.userGpsStop;
    if (newGps != null &&
        (oldGps == null ||
            newGps.latitude != oldGps.latitude ||
            newGps.longitude != oldGps.longitude)) {
      _moveCamera(LatLng(newGps.latitude, newGps.longitude), 13.2);
      return;
    }

    // Focus when user taps a specific hub
    if (widget.selectedStop != null &&
        widget.selectedStop?.id != oldWidget.selectedStop?.id) {
      _moveCamera(
        LatLng(widget.selectedStop!.latitude, widget.selectedStop!.longitude),
        math.max(_currentZoom, 12.6),
      );
    }
  }

  void _moveCamera(LatLng target, double zoom) {
    _currentZoom = zoom.clamp(10.0, 16.5);
    try {
      _mapController.move(target, _currentZoom);
    } catch (_) {
      // Ignore if controller is not attached yet.
    }
  }

  LatLng _initialCenter() {
    if (widget.userGpsStop != null) {
      return LatLng(
        widget.userGpsStop!.latitude,
        widget.userGpsStop!.longitude,
      );
    }
    if (widget.primaryOrigin != null && widget.primaryDestination != null) {
      return LatLng(
        (widget.primaryOrigin!.latitude + widget.primaryDestination!.latitude) /
            2,
        (widget.primaryOrigin!.longitude +
                widget.primaryDestination!.longitude) /
            2,
      );
    }
    return _hyderabadCenter;
  }

  double _initialZoom() {
    if (widget.userGpsStop != null) return 13.0;
    if (widget.primaryOrigin != null && widget.primaryDestination != null) {
      return 12.2;
    }
    return 11.4;
  }

  bool get _isWidgetTest =>
      WidgetsBinding.instance.runtimeType.toString().contains('Test');

  @override
  void dispose() {
    _animController.dispose();
    _mapController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final gps = widget.userGpsStop;

    final polylines = <Polyline>[];
    for (final offer in widget.activeOffers) {
      polylines.add(
        Polyline(
          points: [
            LatLng(offer.pickup.latitude, offer.pickup.longitude),
            ...offer.waypoints.map((w) => LatLng(w.latitude, w.longitude)),
            LatLng(offer.destination.latitude, offer.destination.longitude),
          ],
          color: SafarColors.emerald.withValues(alpha: 0.28),
          strokeWidth: 2.5,
        ),
      );
    }

    final primaryPoints = <LatLng>[];
    if (widget.primaryOrigin != null && widget.primaryDestination != null) {
      primaryPoints.addAll([
        LatLng(widget.primaryOrigin!.latitude, widget.primaryOrigin!.longitude),
        LatLng(
          widget.primaryDestination!.latitude,
          widget.primaryDestination!.longitude,
        ),
      ]);
      polylines.add(
        Polyline(
          points: primaryPoints,
          color: SafarColors.emerald.withValues(alpha: 0.28),
          strokeWidth: 9,
        ),
      );
      polylines.add(
        Polyline(
          points: primaryPoints,
          color: SafarColors.emeraldBright,
          strokeWidth: 3.6,
        ),
      );
    }

    if (widget.passengerPickup != null && widget.passengerDropoff != null) {
      polylines.add(
        Polyline(
          points: [
            LatLng(
              widget.passengerPickup!.latitude,
              widget.passengerPickup!.longitude,
            ),
            LatLng(
              widget.passengerDropoff!.latitude,
              widget.passengerDropoff!.longitude,
            ),
          ],
          color: SafarColors.sky,
          strokeWidth: 3.0,
        ),
      );
    }

    final circles = <CircleMarker>[];
    if (widget.showDemandHalos) {
      for (final stop in widget.stops) {
        if (stop.isCurrentGps) continue;
        circles.add(
          CircleMarker(
            point: LatLng(stop.latitude, stop.longitude),
            radius: 10 + stop.activeCommuters * 0.28,
            color: SafarColors.emerald.withValues(alpha: 0.14),
            borderColor: SafarColors.emerald.withValues(alpha: 0.35),
            borderStrokeWidth: 1,
          ),
        );
      }
    }
    if (gps != null) {
      circles.add(
        CircleMarker(
          point: LatLng(gps.latitude, gps.longitude),
          radius: 22,
          color: SafarColors.sky.withValues(alpha: 0.20),
          borderColor: SafarColors.sky.withValues(alpha: 0.7),
          borderStrokeWidth: 1.5,
        ),
      );
    }

    final markers = <Marker>[];
    for (final stop in widget.stops) {
      if (stop.isCurrentGps) continue;
      final isSelected = widget.selectedStop?.id == stop.id;
      final isEndpoint =
          widget.primaryOrigin?.id == stop.id ||
          widget.primaryDestination?.id == stop.id ||
          widget.passengerPickup?.id == stop.id ||
          widget.passengerDropoff?.id == stop.id;

      markers.add(
        Marker(
          point: LatLng(stop.latitude, stop.longitude),
          width: 126,
          height: 44,
          alignment: Alignment.topCenter,
          child: GestureDetector(
            onTap: widget.onStopSelected != null
                ? () => widget.onStopSelected!(stop)
                : null,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 7,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected || isEndpoint
                        ? SafarColors.bgElevated.withValues(alpha: 0.96)
                        : SafarColors.bgDeep.withValues(alpha: 0.88),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: isSelected
                          ? SafarColors.amber
                          : isEndpoint
                          ? SafarColors.emeraldBright
                          : SafarColors.borderStrong,
                    ),
                  ),
                  child: Text(
                    stop.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: isSelected || isEndpoint
                          ? SafarColors.textPrimary
                          : SafarColors.textSecondary,
                      fontSize: 9.5,
                      fontWeight: isSelected || isEndpoint
                          ? FontWeight.w700
                          : FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 3),
                Container(
                  width: isSelected || isEndpoint ? 11 : 8,
                  height: isSelected || isEndpoint ? 11 : 8,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? SafarColors.amber
                        : isEndpoint
                        ? SafarColors.emeraldBright
                        : SafarColors.textSecondary,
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

    if (gps != null) {
      markers.add(
        Marker(
          point: LatLng(gps.latitude, gps.longitude),
          width: 24,
          height: 24,
          alignment: Alignment.center,
          child: Container(
            width: 16,
            height: 16,
            decoration: BoxDecoration(
              color: SafarColors.sky,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2.5),
              boxShadow: [
                BoxShadow(
                  color: SafarColors.sky.withValues(alpha: 0.75),
                  blurRadius: 12,
                ),
              ],
            ),
          ),
        ),
      );
      markers.add(
        Marker(
          point: LatLng(gps.latitude, gps.longitude),
          width: 136,
          height: 28,
          alignment: Alignment.topCenter,
          child: Transform.translate(
            offset: const Offset(0, -14),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: SafarColors.sky,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.45),
                    blurRadius: 6,
                  ),
                ],
              ),
              child: const Text(
                'You (Current Location)',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF041D29),
                  fontSize: 9.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
        ),
      );
    }

    return Container(
      height: widget.height,
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: const Color(0xFF0D131A),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: SafarColors.borderSubtle),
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
              backgroundColor: const Color(0xFF0D131A),
              onMapReady: () {
                _mapReady = true;
                _currentZoom = _initialZoom();
              },
              onPositionChanged: (camera, _) {
                _currentZoom = camera.zoom;
              },
            ),
            children: [
              if (!_isWidgetTest)
                darkModeTilesContainerBuilder(
                  context,
                  TileLayer(
                    urlTemplate:
                        'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                    userAgentPackageName: 'com.safar.app',
                  ),
                ),
              if (circles.isNotEmpty) CircleLayer(circles: circles),
              if (polylines.isNotEmpty) PolylineLayer(polylines: polylines),
              if (markers.isNotEmpty) MarkerLayer(markers: markers),
              if (primaryPoints.length >= 2)
                AnimatedBuilder(
                  animation: _animController,
                  builder: (context, _) {
                    final t = _animController.value;
                    final start = primaryPoints.first;
                    final end = primaryPoints.last;
                    final movingPoint = LatLng(
                      start.latitude + (end.latitude - start.latitude) * t,
                      start.longitude + (end.longitude - start.longitude) * t,
                    );
                    return MarkerLayer(
                      markers: [
                        Marker(
                          point: movingPoint,
                          width: 22,
                          height: 22,
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: SafarColors.emeraldDark,
                                width: 3,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: SafarColors.emerald.withValues(
                                    alpha: 0.6,
                                  ),
                                  blurRadius: 10,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
            ],
          ),
          if (widget.showPreviewBadge)
            Positioned(
              top: 10,
              left: 10,
              child: PreviewModeBadge(
                label: gps != null
                    ? 'HYDERABAD LIVE GPS'
                    : 'HYDERABAD STREET MAP',
                icon: gps != null
                    ? Icons.my_location_rounded
                    : Icons.map_outlined,
              ),
            ),
          Positioned(
            right: 10,
            bottom: 10,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (widget.onLocatePressed != null) ...[
                  _MapControlButton(
                    tooltip: 'Center on my GPS location',
                    icon: Icons.my_location_rounded,
                    color: gps != null
                        ? SafarColors.sky
                        : SafarColors.emeraldBright,
                    onTap: () {
                      if (gps != null) {
                        _moveCamera(LatLng(gps.latitude, gps.longitude), 13.5);
                      }
                      widget.onLocatePressed?.call();
                    },
                  ),
                  const SizedBox(height: 6),
                ],
                _MapControlButton(
                  tooltip: 'Zoom in',
                  icon: Icons.add_rounded,
                  onTap: () => _moveCamera(
                    _mapController.camera.center,
                    _currentZoom + 1.0,
                  ),
                ),
                const SizedBox(height: 6),
                _MapControlButton(
                  tooltip: 'Zoom out',
                  icon: Icons.remove_rounded,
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

class _MapControlButton extends StatelessWidget {
  final String tooltip;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _MapControlButton({
    required this.tooltip,
    required this.icon,
    this.color = SafarColors.textPrimary,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: SafarColors.bgSurface.withValues(alpha: 0.92),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: const BorderSide(color: SafarColors.borderStrong),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Tooltip(
          message: tooltip,
          child: SizedBox(
            width: 34,
            height: 34,
            child: Icon(icon, size: 18, color: color),
          ),
        ),
      ),
    );
  }
}
