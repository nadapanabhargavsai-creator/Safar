// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../data/preview_data.dart';
import '../models/safar_models.dart';
import '../theme/safar_theme.dart';

/// Searchable Hyderabad location selector supporting preset hubs, extended
/// Hyderabad localities (e.g. Kukatpally, Madhapur, Begumpet), GPS, and custom text.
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
    final picked = await showModalBottomSheet<CampusStop>(
      context: context,
      isScrollControlled: true,
      backgroundColor: SafarColors.bgSurface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => _LocationSearchSheet(
        title: label,
        availableStops: availableStops,
      ),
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
  final List<CampusStop> availableStops;

  const _LocationSearchSheet({
    required this.title,
    required this.availableStops,
  });

  @override
  State<_LocationSearchSheet> createState() => _LocationSearchSheetState();
}

class _LocationSearchSheetState extends State<_LocationSearchSheet> {
  final TextEditingController _queryController = TextEditingController();

  @override
  void dispose() {
    _queryController.dispose();
    super.dispose();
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
          height: MediaQuery.of(context).size.height * 0.68,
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
              Text(
                'Select ${widget.title} (Hyderabad)',
                style: const TextStyle(
                  color: SafarColors.textPrimary,
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _queryController,
                autofocus: true,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText:
                      'Search Kukatpally, JNTUH, HITEC City, Gachibowli...',
                  prefixIcon: const Icon(Icons.search_rounded),
                  suffixIcon: query.isNotEmpty
                      ? IconButton(
                          onPressed: () {
                            _queryController.clear();
                            setState(() {});
                          },
                          icon: const Icon(Icons.close_rounded),
                        )
                      : null,
                ),
              ),
              const SizedBox(height: 12),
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
                      Icons.add_location_alt_rounded,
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
                              stop.isCurrentGps
                                  ? Icons.my_location_rounded
                                  : Icons.location_on_outlined,
                              color: stop.isCurrentGps
                                  ? SafarColors.sky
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
