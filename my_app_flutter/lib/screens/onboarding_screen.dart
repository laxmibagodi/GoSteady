import 'dart:ui';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_app_client/my_app_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart'
    hide UserProfile;

import '../client.dart';
import '../state/ridesure_controller.dart';
import '../theme/gosteady_themes.dart';
import '../theme/ridesure_theme.dart';
import '../widgets/cinematic_route_hero.dart';
import '../widgets/common_widgets.dart';

enum _AuthEntryMode { landing, emailAuth }

/// Cinematic GoSteady Landing & Role-Based Authentication Screen:
/// - Deep midnight-navy urban mobility hero
/// - Illustrated animated corridor preview
/// - Commuter & Driver entry panels connected to Serverpod Auth
/// - Understated Admin Access & Dev/Demo Access in footer
class OnboardingScreen extends StatefulWidget {
  final RideSureController controller;

  const OnboardingScreen({super.key, required this.controller});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  _AuthEntryMode _mode = _AuthEntryMode.landing;
  String _selectedRoleLabel = 'Commuter';

  void _openAuthForRole(String roleLabel) {
    setState(() {
      _selectedRoleLabel = roleLabel;
      _mode = _AuthEntryMode.emailAuth;
    });
  }

  void _openDemoSheet(BuildContext context, RideSureController c) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: const Color(0xFF0C1832),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.science_rounded,
                  color: Color(0xFF22D3EE),
                  size: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  'Development / Hackathon Demo Access',
                  style: GoogleFonts.plusJakartaSans(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            const Text(
              'Instant seeded sign-in for local evaluation only. Production users authenticate via Serverpod Auth.',
              style: TextStyle(color: Color(0xFF94A3B8), fontSize: 12),
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF0284C7),
                  ),
                  onPressed: c.isBusy
                      ? null
                      : () {
                          Navigator.pop(ctx);
                          c.demoSignIn('passenger');
                        },
                  icon: const Icon(Icons.people_rounded, size: 17),
                  label: const Text('Commuter (Aarav)'),
                ),
                FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF059669),
                  ),
                  onPressed: c.isBusy
                      ? null
                      : () {
                          Navigator.pop(ctx);
                          c.demoSignIn('driver');
                        },
                  icon: const Icon(Icons.directions_car_rounded, size: 17),
                  label: const Text('Driver (Priya)'),
                ),
                OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF22D3EE),
                    side: const BorderSide(color: Color(0xFF22D3EE)),
                  ),
                  onPressed: c.isBusy
                      ? null
                      : () {
                          Navigator.pop(ctx);
                          c.demoSignIn('admin');
                        },
                  icon: const Icon(Icons.shield_rounded, size: 17),
                  label: const Text('Admin (Rohan)'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final width = MediaQuery.of(context).size.width;
    final isWide = width >= 860;

    return Scaffold(
      backgroundColor: const Color(0xFF060D1E),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF060D1E),
              Color(0xFF0B1835),
              Color(0xFF07132A),
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: isWide ? 40 : 18,
                vertical: isWide ? 28 : 18,
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: isWide ? 1140 : 520),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Top Brand Bar
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const GoSteadyLogo(height: 30),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'GoSteady',
                                style: GoogleFonts.plusJakartaSans(
                                  color: Colors.white,
                                  fontSize: 17,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: -0.3,
                                ),
                              ),
                              const Text(
                                'Same route. Same time. Reliable squad.',
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: Color(0xFF94A3B8),
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 22),

                    if (_mode == _AuthEntryMode.landing) ...[
                      if (isWide)
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              flex: 6,
                              child: _HeroCopyAndEntries(
                                isWide: true,
                                isBusy: c.isBusy,
                                onCommuter: () => _openAuthForRole('Commuter'),
                                onDriver: () => _openAuthForRole('Driver'),
                              ),
                            ),
                            const SizedBox(width: 28),
                            const Expanded(
                              flex: 5,
                              child: CinematicRouteHero(height: 410),
                            ),
                          ],
                        )
                      else ...[
                        _HeroCopyBlock(),
                        const SizedBox(height: 16),
                        const CinematicRouteHero(height: 195),
                        const SizedBox(height: 18),
                        _RoleGlassPanel(
                          eyebrow: 'COMMUTER',
                          heading: 'Find your ride.',
                          description:
                              'Discover verified commute partners, track your journey and recover when plans change.',
                          ctaLabel: 'Continue as Commuter',
                          accent: const Color(0xFF22D3EE),
                          icon: Icons.people_alt_rounded,
                          isBusy: c.isBusy,
                          onTap: () => _openAuthForRole('Commuter'),
                        ),
                        const SizedBox(height: 12),
                        _RoleGlassPanel(
                          eyebrow: 'DRIVER',
                          heading: 'Share your journey.',
                          description:
                              'Publish your daily route, find reliable commuters and earn recognition for showing up.',
                          ctaLabel: 'Continue as Driver',
                          accent: const Color(0xFF10B981),
                          icon: Icons.directions_car_filled_rounded,
                          isBusy: c.isBusy,
                          onTap: () => _openAuthForRole('Driver'),
                        ),
                      ],
                      const SizedBox(height: 22),
                      // Understated Footer: Admin Access + Dev/Demo Access
                      Wrap(
                        alignment: WrapAlignment.spaceBetween,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 12,
                        runSpacing: 8,
                        children: [
                          TextButton.icon(
                            onPressed: () => _openAuthForRole('Admin'),
                            icon: const Icon(
                              Icons.shield_outlined,
                              size: 15,
                              color: Color(0xFF64748B),
                            ),
                            label: const Text(
                              'Admin Access',
                              style: TextStyle(
                                color: Color(0xFF94A3B8),
                                fontSize: 12,
                              ),
                            ),
                          ),
                          TextButton.icon(
                            onPressed: () => _openDemoSheet(context, c),
                            icon: const Icon(
                              Icons.science_outlined,
                              size: 15,
                              color: Color(0xFF22D3EE),
                            ),
                            label: const Text(
                              'Dev / Demo Access',
                              style: TextStyle(
                                color: Color(0xFF22D3EE),
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ] else ...[
                      Row(
                        children: [
                          TextButton.icon(
                            onPressed: () =>
                                setState(() => _mode = _AuthEntryMode.landing),
                            icon: const Icon(
                              Icons.arrow_back_rounded,
                              size: 18,
                              color: Color(0xFFE2E8F0),
                            ),
                            label: const Text(
                              'Back',
                              style: TextStyle(color: Color(0xFFE2E8F0)),
                            ),
                          ),
                          const Spacer(),
                          StatusPill(
                            label: '${_selectedRoleLabel.toUpperCase()} SIGN IN',
                            color: _selectedRoleLabel == 'Driver'
                                ? const Color(0xFF10B981)
                                : _selectedRoleLabel == 'Admin'
                                ? GoSteadyThemes.adminCyan
                                : const Color(0xFF38BDF8),
                            backgroundColor: const Color(0xFF0F2145),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _selectedRoleLabel == 'Admin'
                                  ? 'Provisioned Admin Sign-In'
                                  : '$_selectedRoleLabel Authentication',
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 17,
                                fontWeight: FontWeight.w800,
                                color: RideSureColors.navy,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _selectedRoleLabel == 'Admin'
                                  ? 'Role authorization is verified server-side via Serverpod Auth.'
                                  : 'Sign in or register with Serverpod Auth to continue to your $_selectedRoleLabel experience.',
                              style: const TextStyle(
                                fontSize: 12,
                                color: RideSureColors.textSecondary,
                              ),
                            ),
                            const SizedBox(height: 12),
                            SignInWidget(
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
                          ],
                        ),
                      ),
                    ],

                    if (c.errorMessage != null) ...[
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: RideSureColors.emergency.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: RideSureColors.emergency.withValues(alpha: 0.45),
                          ),
                        ),
                        child: Text(
                          c.errorMessage!,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFFFCA5A5),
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
      ),
    );
  }
}

class _HeroCopyBlock extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 650),
      curve: Curves.easeOutCubic,
      builder: (context, t, child) {
        return Opacity(
          opacity: t,
          child: Transform.translate(
            offset: Offset(0, (1 - t) * 16),
            child: child,
          ),
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Your daily commute.\nReimagined.',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 32,
              height: 1.08,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.9,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Find your people. Share your route. Never get stranded.',
            style: TextStyle(
              fontSize: 14.5,
              height: 1.45,
              color: Color(0xFFCBD5E1),
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroCopyAndEntries extends StatelessWidget {
  final bool isWide;
  final bool isBusy;
  final VoidCallback onCommuter;
  final VoidCallback onDriver;

  const _HeroCopyAndEntries({
    required this.isWide,
    required this.isBusy,
    required this.onCommuter,
    required this.onDriver,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _HeroCopyBlock(),
        const SizedBox(height: 24),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: _RoleGlassPanel(
                eyebrow: 'COMMUTER',
                heading: 'Find your ride.',
                description:
                    'Discover verified commute partners, track your journey and recover when plans change.',
                ctaLabel: 'Continue as Commuter',
                accent: const Color(0xFF22D3EE),
                icon: Icons.people_alt_rounded,
                isBusy: isBusy,
                onTap: onCommuter,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: _RoleGlassPanel(
                eyebrow: 'DRIVER',
                heading: 'Share your journey.',
                description:
                    'Publish your daily route, find reliable commuters and earn recognition for showing up.',
                ctaLabel: 'Continue as Driver',
                accent: const Color(0xFF10B981),
                icon: Icons.directions_car_filled_rounded,
                isBusy: isBusy,
                onTap: onDriver,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _RoleGlassPanel extends StatelessWidget {
  final String eyebrow;
  final String heading;
  final String description;
  final String ctaLabel;
  final Color accent;
  final IconData icon;
  final bool isBusy;
  final VoidCallback onTap;

  const _RoleGlassPanel({
    required this.eyebrow,
    required this.heading,
    required this.description,
    required this.ctaLabel,
    required this.accent,
    required this.icon,
    required this.isBusy,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: const Color(0xFF0E1D3B).withValues(alpha: 0.72),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: accent.withValues(alpha: 0.28),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(icon, color: accent, size: 18),
                  const SizedBox(width: 8),
                  Text(
                    eyebrow,
                    style: GoogleFonts.jetBrainsMono(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.1,
                      color: accent,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                heading,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 19,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                description,
                style: const TextStyle(
                  fontSize: 12.5,
                  height: 1.45,
                  color: Color(0xFF94A3B8),
                ),
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: accent,
                    foregroundColor: const Color(0xFF061021),
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: isBusy ? null : onTap,
                  icon: const Icon(Icons.arrow_forward_rounded, size: 17),
                  label: Text(
                    ctaLabel,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ],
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
