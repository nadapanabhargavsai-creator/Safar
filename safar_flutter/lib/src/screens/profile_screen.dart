// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:safar_client/safar_client.dart';

import '../animations/safar_motion.dart';
import '../models/safar_models.dart';
import '../state/safar_app_state.dart';
import '../theme/safar_theme.dart';
import '../widgets/safar_brand.dart';
import 'auth_screen.dart';

/// Student Profile, vehicle details, preferences, and Serverpod backend diagnostics.
class ProfileScreen extends StatefulWidget {
  final SafarAppState appState;

  const ProfileScreen({super.key, required this.appState});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _checkingBackend = false;
  BackendHealth? _backendHealth;
  String? _backendError;

  Future<void> _checkLiveBackend() async {
    setState(() {
      _checkingBackend = true;
      _backendError = null;
    });

    try {
      final result = await widget.appState.backend.checkHealth();
      if (!mounted) return;
      setState(() {
        _backendHealth = result;
        _checkingBackend = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _backendHealth = null;
        _backendError = error.toString();
        _checkingBackend = false;
      });
    }
  }

  Future<void> _editVehicleDialog(StudentProfile profile) async {
    var category = profile.vehicle?.category ?? VehicleCategory.car;
    final modelCtrl = TextEditingController(text: profile.vehicle?.model ?? '');
    final colorCtrl = TextEditingController(text: profile.vehicle?.color ?? '');
    final plateCtrl = TextEditingController(
      text: profile.vehicle?.plateNumber ?? '',
    );

    final saved = await showDialog<VehicleInfo>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          backgroundColor: SafarColors.bgSurface,
          title: const Text('Update Vehicle Details'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Wrap(
                spacing: 8,
                children: [
                  ChoiceChip(
                    label: const Text('Car'),
                    selected: category == VehicleCategory.car,
                    onSelected: (_) =>
                        setDialogState(() => category = VehicleCategory.car),
                  ),
                  ChoiceChip(
                    label: const Text('Bike / Two-Wheeler'),
                    selected: category == VehicleCategory.bike,
                    onSelected: (_) =>
                        setDialogState(() => category = VehicleCategory.bike),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              TextField(
                controller: modelCtrl,
                decoration: const InputDecoration(labelText: 'Vehicle Model'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: colorCtrl,
                decoration: const InputDecoration(labelText: 'Color'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: plateCtrl,
                decoration: const InputDecoration(labelText: 'Plate Number'),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                Navigator.of(context).pop(
                  VehicleInfo(
                    category: category,
                    model: modelCtrl.text.trim().isEmpty
                        ? (category == VehicleCategory.bike
                              ? 'Royal Enfield Hunter 350'
                              : 'Hyundai i20')
                        : modelCtrl.text.trim(),
                    color: colorCtrl.text.trim().isEmpty
                        ? 'Graphite'
                        : colorCtrl.text.trim(),
                    plateNumber: plateCtrl.text.trim().isEmpty
                        ? 'TS 09 EX 4821'
                        : plateCtrl.text.trim(),
                    fuelType: profile.vehicle?.fuelType ?? 'Petrol',
                    totalSeats: category == VehicleCategory.bike
                        ? 2
                        : (profile.vehicle?.totalSeats ?? 4),
                    helmetProvided: category == VehicleCategory.bike,
                  ),
                );
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );

    modelCtrl.dispose();
    colorCtrl.dispose();
    plateCtrl.dispose();

    if (saved != null) {
      widget.appState.updateProfile(profile.copyWith(vehicle: saved));
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.appState,
      builder: (context, _) {
        final profile = widget.appState.profile;
        final config = widget.appState.backend.config;

        return Scaffold(
          appBar: AppBar(
            title: const Text(
              'Profile',
              style: TextStyle(fontWeight: FontWeight.w800),
            ),
            actions: const [
              Padding(
                padding: EdgeInsets.only(right: 16),
                child: Center(child: PreviewModeBadge(label: 'UI PREVIEW')),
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
                  // Student identity header
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(18),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 30,
                            backgroundColor: SafarColors.emeraldSoft,
                            child: Text(
                              profile.fullName.isNotEmpty
                                  ? profile.fullName[0].toUpperCase()
                                  : 'S',
                              style: const TextStyle(
                                color: SafarColors.emeraldBright,
                                fontSize: 24,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Flexible(
                                      child: Text(
                                        profile.fullName,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          color: SafarColors.textPrimary,
                                          fontSize: 18,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                    ),
                                    if (profile.verifiedStudent) ...[
                                      const SizedBox(width: 6),
                                      const Icon(
                                        Icons.verified_rounded,
                                        color: SafarColors.emeraldBright,
                                        size: 18,
                                      ),
                                    ],
                                  ],
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  profile.collegeName,
                                  style: const TextStyle(
                                    color: SafarColors.emeraldBright,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  '${profile.departmentYear}\n${profile.collegeEmail}',
                                  style: const TextStyle(
                                    color: SafarColors.textSecondary,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Rating & Savings stats
                  Row(
                    children: [
                      Expanded(
                        child: _StatCard(
                          label: 'Rating',
                          value: '★ ${profile.rating.toStringAsFixed(1)}',
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _StatCard(
                          label: 'Trips',
                          value: '${profile.completedTrips}',
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _StatCard(
                          label: 'Petrol Saved',
                          value: '₹${profile.totalPetrolSavedInr.round()}',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  // Vehicle details
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: SafarColors.emeraldSoft,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              profile.vehicle?.isBike == true
                                  ? Icons.two_wheeler_rounded
                                  : Icons.directions_car_filled_rounded,
                              color: SafarColors.emeraldBright,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Registered Vehicle',
                                  style: TextStyle(
                                    color: SafarColors.textSecondary,
                                    fontSize: 11.5,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  profile.vehicle?.displaySummary ??
                                      'No vehicle added yet',
                                  style: const TextStyle(
                                    color: SafarColors.textPrimary,
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          TextButton(
                            onPressed: () => _editVehicleDialog(profile),
                            child: const Text('Edit'),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Commute preferences
                  Card(
                    child: Column(
                      children: [
                        SwitchListTile(
                          title: const Text('Campus Verified Riders Only'),
                          subtitle: const Text(
                            'Match strictly with verified university emails',
                          ),
                          value: profile.campusOnly,
                          activeThumbColor: SafarColors.emeraldBright,
                          onChanged: (val) => widget.appState.updateProfile(
                            profile.copyWith(campusOnly: val),
                          ),
                        ),
                        const Divider(height: 1),
                        SwitchListTile(
                          title: const Text('AC Preferred'),
                          value: profile.acPreferred,
                          activeThumbColor: SafarColors.emeraldBright,
                          onChanged: (val) => widget.appState.updateProfile(
                            profile.copyWith(acPreferred: val),
                          ),
                        ),
                        const Divider(height: 1),
                        SwitchListTile(
                          title: const Text('Music Friendly'),
                          value: profile.musicFriendly,
                          activeThumbColor: SafarColors.emeraldBright,
                          onChanged: (val) => widget.appState.updateProfile(
                            profile.copyWith(musicFriendly: val),
                          ),
                        ),
                        const Divider(height: 1),
                        SwitchListTile(
                          title: const Text('Quiet Study Commute'),
                          value: profile.quietRide,
                          activeThumbColor: SafarColors.emeraldBright,
                          onChanged: (val) => widget.appState.updateProfile(
                            profile.copyWith(quietRide: val),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Live Serverpod Health Diagnostics
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(
                                Icons.dns_outlined,
                                color: SafarColors.emeraldBright,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Serverpod & PostgreSQL Status',
                                      style: TextStyle(
                                        color: SafarColors.textPrimary,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    Text(
                                      '${config.serverUrl} • ${config.environment.name}',
                                      style: const TextStyle(
                                        color: SafarColors.textSecondary,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              OutlinedButton(
                                onPressed:
                                    _checkingBackend ? null : _checkLiveBackend,
                                child: _checkingBackend
                                    ? const SizedBox(
                                        width: 16,
                                        height: 16,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                        ),
                                      )
                                    : const Text('Test Live'),
                              ),
                            ],
                          ),
                          if (_backendHealth != null) ...[
                            const SizedBox(height: 10),
                            Text(
                              'Live: ${_backendHealth!.status.toUpperCase()} • '
                              'PostgreSQL: ${_backendHealth!.databaseConnected ? 'Connected' : 'Disconnected'} '
                              '(${_backendHealth!.databaseLatencyMs ?? '-'} ms)',
                              style: const TextStyle(
                                color: SafarColors.emeraldBright,
                                fontSize: 12.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ] else if (_backendError != null) ...[
                            const SizedBox(height: 10),
                            Text(
                              _backendError!,
                              style: const TextStyle(
                                color: SafarColors.coral,
                                fontSize: 12.5,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  OutlinedButton.icon(
                    onPressed: () {
                      widget.appState.signOut();
                      Navigator.of(context).pushAndRemoveUntil(
                        SafarPageRoute(
                          builder: (_) => AuthScreen(appState: widget.appState),
                        ),
                        (_) => false,
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: SafarColors.coral,
                      side: BorderSide(
                        color: SafarColors.coral.withValues(alpha: 0.45),
                      ),
                    ),
                    icon: const Icon(Icons.logout_rounded),
                    label: const Text('Sign Out'),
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

class _StatCard extends StatelessWidget {
  final String label;
  final String value;

  const _StatCard({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                color: SafarColors.emeraldBright,
                fontSize: 17,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              label,
              style: const TextStyle(
                color: SafarColors.textSecondary,
                fontSize: 11.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
