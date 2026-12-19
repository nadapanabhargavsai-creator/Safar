import 'dart:convert';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
// import 'package:safar_client/safar_client.dart';

import '../animations/safar_motion.dart';
import '../models/safar_models.dart';
import '../services/image_picker_service.dart';
import '../services/safar_backend_client.dart';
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
  // Hidden for final submission — uncomment along with the diagnostics Card below to re-enable.
  /*
  bool _checkingBackend = false;
  bool _showDebugInfo = false;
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
  */

  Future<void> _saveProfilePhoto(String imageValue) async {
    try {
      await widget.appState.updateBackendProfile(profileImage: imageValue);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            imageValue.isEmpty
                ? 'Profile photo removed.'
                : 'Profile photo updated.',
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
        SnackBar(content: Text('Could not update profile photo: $e')),
      );
    }
  }

  Future<void> _showProfilePhotoSheet(StudentProfile profile) async {
    final hasPhoto =
        profile.profileImage != null && profile.profileImage!.trim().isNotEmpty;

    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: SafarColors.bgSurface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 38,
                  height: 4,
                  decoration: BoxDecoration(
                    color: SafarColors.borderStrong,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                'Profile Photo',
                style: TextStyle(
                  color: SafarColors.textPrimary,
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                leading: const Icon(
                  LucideIcons.imagePlus,
                  color: SafarColors.emerald,
                  size: 20,
                ),
                title: const Text('Upload photo from device'),
                subtitle: const Text(
                  'Auto-cropped square avatar (saved to your profile)',
                  style: TextStyle(
                    fontSize: 12,
                    color: SafarColors.textSecondary,
                  ),
                ),
                onTap: () async {
                  Navigator.of(ctx).pop();
                  final dataUrl = await pickSafarProfileImageDataUrl();
                  if (dataUrl == null || !mounted) return;
                  await _saveProfilePhoto(dataUrl);
                },
              ),
              ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                leading: const Icon(
                  LucideIcons.link,
                  color: SafarColors.emerald,
                  size: 20,
                ),
                title: const Text('Use image URL'),
                subtitle: const Text(
                  'Paste a direct https:// image link',
                  style: TextStyle(
                    fontSize: 12,
                    color: SafarColors.textSecondary,
                  ),
                ),
                onTap: () {
                  Navigator.of(ctx).pop();
                  _promptProfilePhotoUrl(profile);
                },
              ),
              if (hasPhoto)
                ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  leading: const Icon(
                    LucideIcons.trash2,
                    color: SafarColors.coral,
                    size: 20,
                  ),
                  title: const Text(
                    'Remove current photo',
                    style: TextStyle(color: SafarColors.coral),
                  ),
                  onTap: () {
                    Navigator.of(ctx).pop();
                    _saveProfilePhoto('');
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _promptProfilePhotoUrl(StudentProfile profile) async {
    final initial =
        (profile.profileImage != null &&
                profile.profileImage!.startsWith('http'))
            ? profile.profileImage!
            : '';
    final urlCtrl = TextEditingController(text: initial);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: SafarColors.bgSurface,
        title: const Text('Set Profile Photo URL'),
        content: TextField(
          controller: urlCtrl,
          keyboardType: TextInputType.url,
          autofocus: true,
          decoration: const InputDecoration(
            labelText: 'Image URL',
            hintText: 'https://example.com/photo.jpg',
            prefixIcon: Icon(LucideIcons.link, size: 18),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    final url = urlCtrl.text.trim();
    urlCtrl.dispose();
    if (confirmed != true || !mounted) return;
    if (url.isEmpty) {
      await _saveProfilePhoto('');
      return;
    }
    final uri = Uri.tryParse(url);
    if (uri == null || !(uri.isScheme('https') || uri.isScheme('http'))) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Enter a valid http:// or https:// image URL.'),
        ),
      );
      return;
    }
    await _saveProfilePhoto(url);
  }

  Widget _buildProfileAvatar(StudentProfile profile) {
    final rawImage = profile.profileImage?.trim();
    Widget fallbackInitial() => Center(
      child: Text(
        profile.fullName.isNotEmpty ? profile.fullName[0].toUpperCase() : 'S',
        style: const TextStyle(
          color: SafarColors.emeraldBright,
          fontSize: 24,
          fontWeight: FontWeight.w800,
        ),
      ),
    );

    Widget avatarContent = fallbackInitial();
    if (rawImage != null && rawImage.isNotEmpty) {
      if (rawImage.startsWith('data:image/')) {
        final commaIdx = rawImage.indexOf(',');
        if (commaIdx != -1) {
          try {
            final bytes = base64Decode(rawImage.substring(commaIdx + 1));
            avatarContent = Image.memory(
              bytes,
              width: 60,
              height: 60,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => fallbackInitial(),
            );
          } catch (_) {
            avatarContent = fallbackInitial();
          }
        }
      } else if (rawImage.startsWith('http://') ||
          rawImage.startsWith('https://')) {
        avatarContent = Image.network(
          rawImage,
          width: 60,
          height: 60,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => fallbackInitial(),
        );
      }
    }

    return Tooltip(
      message: 'Tap to change profile photo',
      child: GestureDetector(
        onTap: () => _showProfilePhotoSheet(profile),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: const BoxDecoration(
                color: SafarColors.emeraldSoft,
                shape: BoxShape.circle,
              ),
              clipBehavior: Clip.antiAlias,
              child: avatarContent,
            ),
            Positioned(
              right: -2,
              bottom: -2,
              child: Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: SafarColors.emerald,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: SafarColors.bgSurface,
                    width: 2,
                  ),
                ),
                child: const Icon(
                  LucideIcons.camera,
                  size: 12,
                  color: Color(0xFF041C0E),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _editProfileDialog(StudentProfile profile) async {
    final nameCtrl = TextEditingController(text: profile.fullName);
    final collegeCtrl = TextEditingController(text: profile.collegeName);

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: SafarColors.bgSurface,
        title: const Text('Edit Student Profile'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: 'Full Name'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: collegeCtrl,
              decoration: const InputDecoration(labelText: 'College / Campus'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Save'),
          ),
        ],
      ),
    );

    final newName = nameCtrl.text.trim();
    final newCollege = collegeCtrl.text.trim();
    nameCtrl.dispose();
    collegeCtrl.dispose();

    if (confirmed != true || !mounted) return;
    if (newName.length < 2 || newCollege.length < 2) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Name and college must be at least 2 characters.'),
        ),
      );
      return;
    }

    try {
      await widget.appState.updateBackendProfile(
        name: newName,
        college: newCollege,
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profile updated in PostgreSQL.')),
      );
    } on SafarApiException catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message)),
      );
    }
  }

  Future<void> _editVehicleDialog(StudentProfile profile) async {
    var category = profile.vehicle?.category ?? VehicleCategory.car;
    final modelCtrl = TextEditingController(text: profile.vehicle?.model ?? '');
    final plateCtrl = TextEditingController(
      text: profile.vehicle?.plateNumber ?? '',
    );
    var seats = category == VehicleCategory.bike
        ? 2
        : (profile.vehicle?.totalSeats ?? 4).clamp(2, 6);

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          backgroundColor: SafarColors.bgSurface,
          title: Text(
            profile.vehicle?.backendVehicleId != null
                ? 'Update Vehicle Details'
                : 'Add Vehicle Details',
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Wrap(
                spacing: 8,
                children: [
                  ChoiceChip(
                    label: const Text('Car'),
                    selected: category == VehicleCategory.car,
                    onSelected: (_) => setDialogState(() {
                      category = VehicleCategory.car;
                      if (seats < 2) seats = 4;
                    }),
                  ),
                  ChoiceChip(
                    label: const Text('Bike / Two-Wheeler'),
                    selected: category == VehicleCategory.bike,
                    onSelected: (_) => setDialogState(() {
                      category = VehicleCategory.bike;
                      seats = 2;
                    }),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              TextField(
                controller: modelCtrl,
                decoration: InputDecoration(
                  labelText: category == VehicleCategory.bike
                      ? 'Bike / Scooter Model'
                      : 'Car Model',
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: plateCtrl,
                decoration: const InputDecoration(
                  labelText: 'Registration Plate (e.g. TS 09 EX 4821)',
                ),
              ),
              if (category == VehicleCategory.car) ...[
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Total Vehicle Seats'),
                    DropdownButton<int>(
                      value: seats,
                      dropdownColor: SafarColors.bgSurface,
                      items: [2, 3, 4, 5, 6]
                          .map(
                            (s) => DropdownMenuItem(
                              value: s,
                              child: Text('$s seats'),
                            ),
                          )
                          .toList(),
                      onChanged: (v) {
                        if (v != null) setDialogState(() => seats = v);
                      },
                    ),
                  ],
                ),
              ],
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );

    final model = modelCtrl.text.trim();
    final plate = plateCtrl.text.trim().toUpperCase();
    modelCtrl.dispose();
    plateCtrl.dispose();

    if (confirmed != true || !mounted) return;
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

    try {
      await widget.appState.saveVehicle(
        existingVehicleId: profile.vehicle?.backendVehicleId,
        category: category,
        model: model,
        registrationNumber: plate,
        totalSeats: category == VehicleCategory.bike ? 2 : seats,
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vehicle saved to PostgreSQL.')),
      );
    } on SafarApiException catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.appState,
      builder: (context, _) {
        final profile = widget.appState.profile;
        // final config = widget.appState.backend.config;

        return Scaffold(
          appBar: AppBar(
            title: const Text(
              'Profile',
              style: TextStyle(fontWeight: FontWeight.w800),
            ),
            actions: const [
              Padding(
                padding: EdgeInsets.only(right: 16),
                child: Center(child: LiveBackendBadge(label: 'LIVE PROFILE')),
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
                          _buildProfileAvatar(profile),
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
                                        LucideIcons.badgeCheck,
                                        color: SafarColors.emerald,
                                        size: 16,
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
                          IconButton(
                            tooltip: 'Edit profile',
                            onPressed: () => _editProfileDialog(profile),
                            icon: const Icon(LucideIcons.pencil, size: 18),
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
                                  ? LucideIcons.bike
                                  : LucideIcons.car,
                              color: SafarColors.emerald,
                              size: 20,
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
                            child: Text(
                              profile.vehicle?.backendVehicleId != null
                                  ? 'Edit'
                                  : 'Add',
                            ),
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
                          onChanged: (val) => widget.appState.updateBackendProfile(
                            localPreferences: profile.copyWith(campusOnly: val),
                          ),
                        ),
                        const Divider(height: 1),
                        SwitchListTile(
                          title: const Text('AC Preferred'),
                          value: profile.acPreferred,
                          activeThumbColor: SafarColors.emeraldBright,
                          onChanged: (val) => widget.appState.updateBackendProfile(
                            localPreferences: profile.copyWith(acPreferred: val),
                          ),
                        ),
                        const Divider(height: 1),
                        SwitchListTile(
                          title: const Text('Music Friendly'),
                          value: profile.musicFriendly,
                          activeThumbColor: SafarColors.emeraldBright,
                          onChanged: (val) => widget.appState.updateBackendProfile(
                            localPreferences: profile.copyWith(musicFriendly: val),
                          ),
                        ),
                        const Divider(height: 1),
                        SwitchListTile(
                          title: const Text('Quiet Study Commute'),
                          value: profile.quietRide,
                          activeThumbColor: SafarColors.emeraldBright,
                          onChanged: (val) => widget.appState.updateBackendProfile(
                            localPreferences: profile.copyWith(quietRide: val),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Live Serverpod Health Diagnostics, Demo Mode & Debug Info
                  // Hidden (commented out) for final submission — remove /* ... */ to restore.
                  /*
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(
                                LucideIcons.server,
                                color: SafarColors.emerald,
                                size: 20,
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
                          const Divider(height: 22),
                          Row(
                            children: [
                              const Expanded(
                                child: Text(
                                  'DEMO MODE: Populate Hyderabad Car & Bike rides in PostgreSQL for judging.',
                                  style: TextStyle(
                                    color: SafarColors.textSecondary,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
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
                                          'DEMO MODE: $count Hyderabad rides active in PostgreSQL.',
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
                                icon: const Icon(LucideIcons.zap, size: 16),
                                label: const Text('Seed Demo'),
                              ),
                            ],
                          ),
                          const Divider(height: 22),
                          SwitchListTile(
                            contentPadding: EdgeInsets.zero,
                            title: const Text(
                              'Developer / Debug Info',
                              style: TextStyle(fontSize: 13),
                            ),
                            subtitle: const Text(
                              'Show raw GPS coordinates & hub diagnostics',
                              style: TextStyle(
                                fontSize: 11.5,
                                color: SafarColors.textMuted,
                              ),
                            ),
                            value: _showDebugInfo,
                            activeThumbColor: SafarColors.emerald,
                            onChanged: (v) =>
                                setState(() => _showDebugInfo = v),
                          ),
                          if (_showDebugInfo) ...[
                            const SizedBox(height: 6),
                            Text(
                              widget.appState.currentLocationStop != null
                                  ? 'GPS: ${widget.appState.currentLocationStop!.area}'
                                  : 'GPS: Not acquired yet',
                              style: const TextStyle(
                                color: SafarColors.textMuted,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  */

                  OutlinedButton.icon(
                    onPressed: () async {
                      await widget.appState.signOut();
                      if (!context.mounted) return;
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
                    icon: const Icon(LucideIcons.logOut, size: 18),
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
