// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:my_app_client/my_app_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart'
    hide UserProfile;

import '../client.dart';
import '../state/ridesure_controller.dart';
import '../theme/gosteady_themes.dart';
import '../theme/ridesure_theme.dart';
import '../widgets/common_widgets.dart';

enum _AuthEntryMode { landing, emailAuth }

/// Role-based GoSteady Entry Screen:
/// - Driver Login / Registration
/// - Commuter Login / Registration
/// - Admin Login (provisioned accounts only; no public self-registration)
class OnboardingScreen extends StatefulWidget {
  final RideSureController controller;

  const OnboardingScreen({super.key, required this.controller});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  _AuthEntryMode _mode = _AuthEntryMode.landing;
  String _selectedRoleLabel = 'Commuter';

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;

    return Scaffold(
      backgroundColor: RideSureColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Official GoSteady Logo Hero
                  Container(
                    padding: const EdgeInsets.fromLTRB(20, 22, 20, 18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(color: RideSureColors.border),
                      boxShadow: [
                        BoxShadow(
                          color: RideSureColors.navy.withValues(alpha: 0.06),
                          blurRadius: 24,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: const Column(
                      children: [
                        GoSteadyLogo(height: 155),
                        SizedBox(height: 10),
                        Text(
                          'Same route. Same time. Reliable squad.',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: RideSureColors.navy,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 6),
                        Text(
                          'Reliability-first shared commuting powered by the Zero-Stranding Engine.',
                          style: TextStyle(
                            fontSize: 12.5,
                            color: RideSureColors.textSecondary,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),

                  if (_mode == _AuthEntryMode.landing) ...[
                    _RoleEntryCard(
                      title: 'Driver Experience',
                      subtitle:
                          'Share your daily Hyderabad commute, earn TrustScore & rewards.',
                      demoName: 'Priya Sharma (Gold Driver)',
                      accent: RideSureColors.emerald,
                      icon: Icons.directions_car_rounded,
                      primaryLabel: 'Demo Driver Login',
                      secondaryLabel: 'Register / Email Sign-In',
                      isBusy: c.isBusy,
                      onPrimary: () => c.demoSignIn('driver'),
                      onSecondary: () => setState(() {
                        _selectedRoleLabel = 'Driver';
                        _mode = _AuthEntryMode.emailAuth;
                      }),
                    ),
                    const SizedBox(height: 12),
                    _RoleEntryCard(
                      title: 'Commuter Experience',
                      subtitle:
                          'Find verified rides, track live ETA, and recover instantly if cancelled.',
                      demoName: 'Aarav Kulkarni (Reliable Commuter)',
                      accent: RideSureColors.mobility,
                      icon: Icons.people_rounded,
                      primaryLabel: 'Demo Commuter Login',
                      secondaryLabel: 'Register / Email Sign-In',
                      isBusy: c.isBusy,
                      onPrimary: () => c.demoSignIn('passenger'),
                      onSecondary: () => setState(() {
                        _selectedRoleLabel = 'Commuter';
                        _mode = _AuthEntryMode.emailAuth;
                      }),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: GoSteadyThemes.adminBg,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: GoSteadyThemes.adminBorder),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(9),
                                decoration: BoxDecoration(
                                  color: GoSteadyThemes.adminCyan.withValues(
                                    alpha: 0.16,
                                  ),
                                  borderRadius: BorderRadius.circular(11),
                                ),
                                child: const Icon(
                                  Icons.admin_panel_settings_rounded,
                                  color: GoSteadyThemes.adminCyan,
                                  size: 20,
                                ),
                              ),
                              const SizedBox(width: 10),
                              const Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Admin Command Center',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w800,
                                        fontSize: 15,
                                      ),
                                    ),
                                    Text(
                                      'Provisioned accounts only • Server-enforced RBAC',
                                      style: TextStyle(
                                        color: GoSteadyThemes.adminTextSecondary,
                                        fontSize: 11.5,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          SizedBox(
                            width: double.infinity,
                            child: FilledButton.icon(
                              style: FilledButton.styleFrom(
                                backgroundColor: GoSteadyThemes.adminCyan,
                                foregroundColor: GoSteadyThemes.adminBg,
                              ),
                              onPressed: c.isBusy
                                  ? null
                                  : () => c.demoSignIn('admin'),
                              icon: const Icon(Icons.shield_rounded, size: 17),
                              label: const Text('Admin Login (Rohan Nair)'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ] else ...[
                    Row(
                      children: [
                        TextButton.icon(
                          onPressed: () =>
                              setState(() => _mode = _AuthEntryMode.landing),
                          icon: const Icon(Icons.arrow_back_rounded, size: 18),
                          label: const Text('All Roles'),
                        ),
                        const Spacer(),
                        StatusPill(
                          label: '$_selectedRoleLabel AUTH',
                          color: _selectedRoleLabel == 'Driver'
                              ? RideSureColors.emerald
                              : RideSureColors.mobility,
                          backgroundColor: Colors.white,
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: RideSureColors.surface,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: RideSureColors.border),
                      ),
                      child: SignInWidget(
                        client: client,
                        onAuthenticated: () {
                          showRideSureToast(
                            context,
                            'Signed in with Serverpod Auth.',
                            isSuccess: true,
                          );
                        },
                        onError: (err) {
                          showRideSureToast(
                            context,
                            'Sign-in failed: $err',
                            isError: true,
                          );
                        },
                      ),
                    ),
                  ],

                  if (c.errorMessage != null) ...[
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: RideSureColors.emergencySoft,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: RideSureColors.emergency.withValues(alpha: 0.3),
                        ),
                      ),
                      child: Text(
                        c.errorMessage!,
                        style: const TextStyle(
                          fontSize: 12,
                          color: RideSureColors.emergency,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Separate Driver & Commuter Profile Registration screen after Serverpod Auth.
/// Public registration can only select Driver or Commuter (never Admin).
class ProfileSetupScreen extends StatefulWidget {
  final RideSureController controller;

  const ProfileSetupScreen({super.key, required this.controller});

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  bool _isDriver = false;
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController(text: '+91-98490-00000');
  final _orgCtrl = TextEditingController(text: 'IIIT Hyderabad');
  final _homeCtrl = TextEditingController(text: 'Madhapur Metro');
  final _destCtrl = TextEditingController(text: 'IIIT Hyderabad, Gachibowli');
  final _timeCtrl = TextEditingController(text: '08:15');
  final _returnCtrl = TextEditingController(text: '17:45');
  final _emgNameCtrl = TextEditingController();
  final _emgPhoneCtrl = TextEditingController();

  // Driver vehicle fields
  final _makeCtrl = TextEditingController(text: 'Hyundai');
  final _modelCtrl = TextEditingController(text: 'i20');
  final _colorCtrl = TextEditingController(text: 'White');
  final _plateCtrl = TextEditingController(text: 'TS-09-GS-1234');
  int _seats = 3;
  CommuterType _type = CommuterType.college;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _orgCtrl.dispose();
    _homeCtrl.dispose();
    _destCtrl.dispose();
    _timeCtrl.dispose();
    _returnCtrl.dispose();
    _emgNameCtrl.dispose();
    _emgPhoneCtrl.dispose();
    _makeCtrl.dispose();
    _modelCtrl.dispose();
    _colorCtrl.dispose();
    _plateCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _isDriver ? 'Driver Registration' : 'Commuter Registration',
        ),
        actions: [
          TextButton(
            onPressed: c.signOut,
            child: const Text('Sign out'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Role selector (Driver or Commuter only — Admin cannot be self-assigned)
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: RideSureColors.surfaceMuted,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: _SegmentButton(
                      label: 'Commuter',
                      selected: !_isDriver,
                      onTap: () => setState(() => _isDriver = false),
                    ),
                  ),
                  Expanded(
                    child: _SegmentButton(
                      label: 'Driver',
                      selected: _isDriver,
                      onTap: () => setState(() => _isDriver = true),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _nameCtrl,
              decoration: const InputDecoration(labelText: 'Full Name'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _phoneCtrl,
              decoration: const InputDecoration(labelText: 'Phone Number'),
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField<CommuterType>(
              initialValue: _type,
              decoration: const InputDecoration(labelText: 'Commuter Type'),
              items: const [
                DropdownMenuItem(
                  value: CommuterType.college,
                  child: Text('College'),
                ),
                DropdownMenuItem(
                  value: CommuterType.office,
                  child: Text('Office'),
                ),
              ],
              onChanged: (v) {
                if (v != null) setState(() => _type = v);
              },
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _orgCtrl,
              decoration: const InputDecoration(
                labelText: 'College / Organization',
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _homeCtrl,
              decoration: InputDecoration(
                labelText: _isDriver ? 'Starting Area' : 'Pickup Area',
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _destCtrl,
              decoration: const InputDecoration(labelText: 'Destination'),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _timeCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Departure (HH:MM)',
                    ),
                  ),
                ),
                if (_isDriver) ...[
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: _returnCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Return (HH:MM)',
                      ),
                    ),
                  ),
                ],
              ],
            ),
            if (_isDriver) ...[
              const SizedBox(height: 16),
              const Text(
                'Vehicle Details',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: RideSureColors.navy,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _makeCtrl,
                      decoration: const InputDecoration(labelText: 'Make'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: _modelCtrl,
                      decoration: const InputDecoration(labelText: 'Model'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _colorCtrl,
                      decoration: const InputDecoration(labelText: 'Colour'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: _plateCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Registration Plate',
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  const Text('Available Seats:'),
                  const Spacer(),
                  IconButton(
                    onPressed: _seats > 1
                        ? () => setState(() => _seats--)
                        : null,
                    icon: const Icon(Icons.remove_circle_outline),
                  ),
                  Text('$_seats', style: const TextStyle(fontWeight: FontWeight.w700)),
                  IconButton(
                    onPressed: _seats < 6
                        ? () => setState(() => _seats++)
                        : null,
                    icon: const Icon(Icons.add_circle_outline),
                  ),
                ],
              ),
            ],
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _emgNameCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Emergency Contact Name',
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: _emgPhoneCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Emergency Phone',
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: c.isBusy
                  ? null
                  : () async {
                      if (_nameCtrl.text.trim().isEmpty) {
                        showRideSureToast(
                          context,
                          'Please enter your full name.',
                          isError: true,
                        );
                        return;
                      }
                      if (_isDriver) {
                        await c.registerDriver(
                          fullName: _nameCtrl.text,
                          phone: _phoneCtrl.text,
                          commuterType: _type,
                          organization: _orgCtrl.text,
                          originLabel: _homeCtrl.text,
                          destinationLabel: _destCtrl.text,
                          preferredDepartureTime: _timeCtrl.text,
                          returnTime: _returnCtrl.text,
                          emergencyContactName: _emgNameCtrl.text,
                          emergencyContactPhone: _emgPhoneCtrl.text,
                          vehicleMake: _makeCtrl.text,
                          vehicleModel: _modelCtrl.text,
                          vehicleColor: _colorCtrl.text,
                          plateNumber: _plateCtrl.text,
                          totalSeats: _seats,
                        );
                      } else {
                        await c.registerCommuter(
                          fullName: _nameCtrl.text,
                          phone: _phoneCtrl.text,
                          commuterType: _type,
                          organization: _orgCtrl.text,
                          pickupLabel: _homeCtrl.text,
                          destinationLabel: _destCtrl.text,
                          preferredDepartureTime: _timeCtrl.text,
                          emergencyContactName: _emgNameCtrl.text,
                          emergencyContactPhone: _emgPhoneCtrl.text,
                        );
                      }
                    },
              child: Text(
                _isDriver
                    ? 'Complete Driver Registration'
                    : 'Complete Commuter Registration',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RoleEntryCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String demoName;
  final Color accent;
  final IconData icon;
  final String primaryLabel;
  final String secondaryLabel;
  final bool isBusy;
  final VoidCallback onPrimary;
  final VoidCallback onSecondary;

  const _RoleEntryCard({
    required this.title,
    required this.subtitle,
    required this.demoName,
    required this.accent,
    required this.icon,
    required this.primaryLabel,
    required this.secondaryLabel,
    required this.isBusy,
    required this.onPrimary,
    required this.onSecondary,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: RideSureColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: RideSureColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: accent, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w800,
                        color: RideSureColors.navy,
                      ),
                    ),
                    Text(
                      demoName,
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                        color: accent,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 12.5,
              color: RideSureColors.textSecondary,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: FilledButton(
                  style: FilledButton.styleFrom(backgroundColor: accent),
                  onPressed: isBusy ? null : onPrimary,
                  child: Text(primaryLabel),
                ),
              ),
              const SizedBox(width: 8),
              OutlinedButton(
                onPressed: isBusy ? null : onSecondary,
                child: Text(secondaryLabel),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SegmentButton extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _SegmentButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(9),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: selected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(9),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: selected
                ? RideSureColors.navy
                : RideSureColors.textSecondary,
          ),
        ),
      ),
    );
  }
}
