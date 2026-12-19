// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../data/preview_data.dart';
import '../models/safar_models.dart';
import '../theme/safar_theme.dart';

/// Opens the reusable Google Maps-style Hyderabad location search sheet.
/// Returns a selected [CampusStop], or `null` if dismissed.
/// When [onClearSaved] is provided, a "Remove saved location" button is shown.
Future<CampusStop?> showSafarLocationSearchSheet(
  BuildContext context, {
  required String title,
  required List<CampusStop> availableStops,
  String? subtitle,
  CampusStop? currentSaved,
  VoidCallback? onClearSaved,
  Future<CampusStop?> Function()? onUseCurrentGps,
}) {
  return showModalBottomSheet<CampusStop>(
    context: context,
    isScrollControlled: true,
    backgroundColor: SafarColors.bgSurface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (ctx) => _LocationSearchSheet(
      title: title,
      subtitle: subtitle,
      currentSaved: currentSaved,
      availableStops: availableStops,
      onClearSaved: onClearSaved,
      onUseCurrentGps: onUseCurrentGps,
    ),
  );
}

/// Searchable Hyderabad location selector supporting preset hubs, extended
/// Hyderabad localities (e.g. Kukatpally, CMREC, Madhapur, Begumpet), GPS, and custom text.
class SafarLocationField extends StatelessWidget {
  final String label;
  final CampusStop selected;
  final List<CampusStop> availableStops;
  final IconData icon;
  final Color iconColor;
  final ValueChanged<CampusStop> onSelected;

  const SafarLocationField({
    super.key,
    required this.label,
    required this.selected,
    required this.availableStops,
    required this.icon,
    required this.iconColor,
    required this.onSelected,
  });

  Future<void> _openPicker(BuildContext context) async {
    final picked = await showSafarLocationSearchSheet(
      context,
      title: 'Select $label (Hyderabad)',
      availableStops: availableStops,
    );
    if (picked != null) {
      onSelected(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => _openPicker(context),
      borderRadius: BorderRadius.circular(14),
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: iconColor, size: 18),
          suffixIcon: const Icon(LucideIcons.search, size: 18),
        ),
        child: Text(
          '${selected.name} (${selected.area})',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: SafarColors.textPrimary,
            fontSize: 14.5,
          ),
        ),
      ),
    );
  }
}

class _LocationSearchSheet extends StatefulWidget {
  final String title;
  final String? subtitle;
  final CampusStop? currentSaved;
  final List<CampusStop> availableStops;
  final VoidCallback? onClearSaved;
  final Future<CampusStop?> Function()? onUseCurrentGps;

  const _LocationSearchSheet({
    required this.title,
    this.subtitle,
    this.currentSaved,
    required this.availableStops,
    this.onClearSaved,
    this.onUseCurrentGps,
  });

  @override
  State<_LocationSearchSheet> createState() => _LocationSearchSheetState();
}

class _LocationSearchSheetState extends State<_LocationSearchSheet> {
  final TextEditingController _queryController = TextEditingController();
  bool _locating = false;

  @override
  void dispose() {
    _queryController.dispose();
    super.dispose();
  }

  Future<void> _useGps() async {
    if (widget.onUseCurrentGps == null || _locating) return;
    setState(() => _locating = true);
    final stop = await widget.onUseCurrentGps!();
    if (!mounted) return;
    setState(() => _locating = false);
    if (stop != null) {
      Navigator.of(context).pop(stop);
    }
  }

  IconData _iconForStop(CampusStop stop) {
    if (stop.isCurrentGps) return LucideIcons.locateFixed;
    final lower = '${stop.name} ${stop.area}'.toLowerCase();
    if (lower.contains('cmr') ||
        lower.contains('college') ||
        lower.contains('university') ||
        lower.contains('iiit') ||
        lower.contains('cbit') ||
        lower.contains('jntu') ||
        lower.contains('bits')) {
      return LucideIcons.graduationCap;
    }
    if (lower.contains('metro') || lower.contains('railway') || lower.contains('junction')) {
      return LucideIcons.trainFront;
    }
    return LucideIcons.mapPin;
  }

  @override
  Widget build(BuildContext context) {
    final query = _queryController.text.trim();
    final results = SafarPreviewData.searchLocations(
      query,
      widget.availableStops,
    );

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          left: 16,
          right: 16,
          top: 14,
          bottom: MediaQuery.of(context).viewInsets.bottom + 16,
        ),
        child: SizedBox(
          height: MediaQuery.of(context).size.height * 0.72,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: SafarColors.borderStrong,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.title,
                          style: const TextStyle(
                            color: SafarColors.textPrimary,
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        if (widget.subtitle != null) ...[
                          const SizedBox(height: 2),
                          Text(
                            widget.subtitle!,
                            style: const TextStyle(
                              color: SafarColors.textSecondary,
                              fontSize: 12.5,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  if (widget.currentSaved != null && widget.onClearSaved != null)
                    TextButton.icon(
                      onPressed: () {
                        widget.onClearSaved!();
                        Navigator.of(context).pop();
                      },
                      icon: const Icon(LucideIcons.trash2, size: 15),
                      label: const Text('Remove'),
                      style: TextButton.styleFrom(
                        foregroundColor: SafarColors.coral,
                      ),
                    ),
                ],
              ),
              if (widget.currentSaved != null) ...[
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: SafarColors.emeraldSoft,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: SafarColors.emerald.withValues(alpha: 0.4),
                    ),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        LucideIcons.bookmarkCheck,
                        size: 16,
                        color: SafarColors.emerald,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Currently saved: ${widget.currentSaved!.name}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: SafarColors.emerald,
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 12),
              TextField(
                controller: _queryController,
                autofocus: true,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText:
                      'Search Kukatpally, CMREC, HITEC City, Gachibowli...',
                  prefixIcon: const Icon(LucideIcons.search, size: 18),
                  suffixIcon: query.isNotEmpty
                      ? IconButton(
                          onPressed: () {
                            _queryController.clear();
                            setState(() {});
                          },
                          icon: const Icon(LucideIcons.x, size: 16),
                        )
                      : null,
                ),
              ),
              const SizedBox(height: 10),
              if (widget.onUseCurrentGps != null && query.isEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: ListTile(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: const BorderSide(color: SafarColors.borderSubtle),
                    ),
                    tileColor: SafarColors.bgDeep,
                    leading: _locating
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: SafarColors.userLocationBlue,
                            ),
                          )
                        : const Icon(
                            LucideIcons.locateFixed,
                            size: 18,
                            color: SafarColors.userLocationBlue,
                          ),
                    title: const Text(
                      'Use current GPS location',
                      style: TextStyle(
                        color: SafarColors.textPrimary,
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                    subtitle: const Text(
                      'Detect your position and save it',
                      style: TextStyle(
                        color: SafarColors.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                    onTap: _useGps,
                  ),
                ),
              if (query.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                      side: BorderSide(
                        color: SafarColors.emerald.withValues(alpha: 0.45),
                      ),
                    ),
                    tileColor: SafarColors.emeraldSoft,
                    leading: const Icon(
                      LucideIcons.mapPinPlus,
                      size: 18,
                      color: SafarColors.emeraldBright,
                    ),
                    title: Text(
                      'Use "$query" (Hyderabad)',
                      style: const TextStyle(
                        color: SafarColors.emeraldBright,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    subtitle: const Text(
                      'Resolve coordinates and match rides passing nearby',
                      style: TextStyle(
                        color: SafarColors.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                    onTap: () {
                      final resolved = SafarPreviewData.resolveLocationInput(
                        query,
                        widget.availableStops,
                      );
                      Navigator.of(context).pop(resolved);
                    },
                  ),
                ),
              Expanded(
                child: results.isEmpty
                    ? const Center(
                        child: Text(
                          'Tap the highlighted option above to use this Hyderabad locality.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: SafarColors.textSecondary,
                            fontSize: 13,
                          ),
                        ),
                      )
                    : ListView.separated(
                        itemCount: results.length,
                        separatorBuilder: (_, _) => const Divider(height: 1),
                        itemBuilder: (context, index) {
                          final stop = results[index];
                          return ListTile(
                            leading: Icon(
                              _iconForStop(stop),
                              size: 18,
                              color: stop.isCurrentGps
                                  ? SafarColors.userLocationBlue
                                  : SafarColors.emeraldBright,
                            ),
                            title: Text(
                              stop.name,
                              style: const TextStyle(
                                color: SafarColors.textPrimary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            subtitle: Text(
                              stop.area,
                              style: const TextStyle(
                                color: SafarColors.textSecondary,
                                fontSize: 12,
                              ),
                            ),
                            onTap: () => Navigator.of(context).pop(stop),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
