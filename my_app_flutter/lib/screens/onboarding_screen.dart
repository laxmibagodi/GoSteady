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
      if (roleLabel == 'Driver') {
        widget.controller.preferredDriverRoleOnSignUp = true;
      } else if (roleLabel == 'Commuter') {
        widget.controller.preferredDriverRoleOnSignUp = false;
      }
      _mode = _AuthEntryMode.emailAuth;
    });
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
                    // Centered Top Brand Hero
                    Center(
                      child: Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFF22D3EE).withValues(
                                    alpha: 0.18,
                                  ),
                                  blurRadius: 24,
                                  offset: const Offset(0, 8),
                                ),
                              ],
                            ),
                            child: const GoSteadyLogo(height: 56),
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            'Same route. Same time. Reliable squad.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Color(0xFF94A3B8),
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 22),

                    if (_mode == _AuthEntryMode.landing) ...[
                      if (isWide)
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              flex: 6,
                              child: _LandingHeroAndCtas(
                                isBusy: c.isBusy,
                                onSignUp: () => _openAuthForRole('Sign Up'),
                                onLogIn: () => _openAuthForRole('Log In'),
                              ),
                            ),
                            const SizedBox(width: 28),
                            const Expanded(
                              flex: 5,
                              child: CinematicRouteHero(height: 400),
                            ),
                          ],
                        )
                      else ...[
                        _HeroCopyBlock(),
                        const SizedBox(height: 16),
                        const CinematicRouteHero(height: 205),
                        const SizedBox(height: 18),
                        _LandingActionButtons(
                          isBusy: c.isBusy,
                          onSignUp: () => _openAuthForRole('Sign Up'),
                          onLogIn: () => _openAuthForRole('Log In'),
                        ),
                        const SizedBox(height: 16),
                        const _FeatureHighlightsStrip(),
                      ],
                      const SizedBox(height: 20),
                      // Understated Footer: Admin Access only
                      Center(
                        child: TextButton.icon(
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
                                  : 'Sign In / Sign Up to GoSteady',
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
                                  : 'Select your role below and sign in or register with Serverpod Auth.',
                              style: const TextStyle(
                                fontSize: 12,
                                color: RideSureColors.textSecondary,
                              ),
                            ),
                            if (_selectedRoleLabel != 'Admin') ...[
                              const SizedBox(height: 12),
                              const Text(
                                'How would you like to use GoSteady?',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: RideSureColors.navy,
                                ),
                              ),
                              const SizedBox(height: 6),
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
                                        selected: _selectedRoleLabel != 'Driver',
                                        onTap: () {
                                          setState(
                                            () => _selectedRoleLabel = 'Commuter',
                                          );
                                          c.preferredDriverRoleOnSignUp = false;
                                        },
                                      ),
                                    ),
                                    Expanded(
                                      child: _SegmentButton(
                                        label: 'Driver',
                                        selected: _selectedRoleLabel == 'Driver',
                                        onTap: () {
                                          setState(
                                            () => _selectedRoleLabel = 'Driver',
                                          );
                                          c.preferredDriverRoleOnSignUp = true;
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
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

class _LandingHeroAndCtas extends StatelessWidget {
  final bool isBusy;
  final VoidCallback onSignUp;
  final VoidCallback onLogIn;

  const _LandingHeroAndCtas({
    required this.isBusy,
    required this.onSignUp,
    required this.onLogIn,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _HeroCopyBlock(),
        const SizedBox(height: 22),
        _LandingActionButtons(
          isBusy: isBusy,
          onSignUp: onSignUp,
          onLogIn: onLogIn,
        ),
        const SizedBox(height: 20),
        const _FeatureHighlightsStrip(),
      ],
    );
  }
}

class _LandingActionButtons extends StatelessWidget {
  final bool isBusy;
  final VoidCallback onSignUp;
  final VoidCallback onLogIn;

  const _LandingActionButtons({
    required this.isBusy,
    required this.onSignUp,
    required this.onLogIn,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFF10B981),
              foregroundColor: const Color(0xFF041410),
              padding: const EdgeInsets.symmetric(vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            onPressed: isBusy ? null : onSignUp,
            icon: const Icon(Icons.person_add_alt_1_rounded, size: 18),
            label: const Text(
              'Sign Up',
              style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFF22D3EE),
              side: const BorderSide(color: Color(0xFF22D3EE), width: 1.4),
              padding: const EdgeInsets.symmetric(vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            onPressed: isBusy ? null : onLogIn,
            icon: const Icon(Icons.login_rounded, size: 18),
            label: const Text(
              'Log In',
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
            ),
          ),
        ),
      ],
    );
  }
}

class _FeatureHighlightsStrip extends StatelessWidget {
  const _FeatureHighlightsStrip();

  static const _items = [
    (Icons.auto_awesome_rounded, 'Smart Ride Matching'),
    (Icons.psychology_alt_rounded, 'Predictive No-Show Intelligence'),
    (Icons.bolt_rounded, 'Zero-Stranding Engine'),
    (Icons.verified_user_rounded, 'TrustPass'),
    (Icons.my_location_rounded, 'Live Ride Coordination'),
  ];

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: _items
          .map(
            (item) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              decoration: BoxDecoration(
                color: const Color(0xFF0E1D3B).withValues(alpha: 0.72),
                borderRadius: BorderRadius.circular(99),
                border: Border.all(
                  color: const Color(0xFF22D3EE).withValues(alpha: 0.22),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(item.$1, size: 14, color: const Color(0xFF22D3EE)),
                  const SizedBox(width: 6),
                  Text(
                    item.$2,
                    style: const TextStyle(
                      color: Color(0xFFE2E8F0),
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          )
          .toList(),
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
  late bool _isDriver;

  @override
  void initState() {
    super.initState();
    _isDriver = widget.controller.preferredDriverRoleOnSignUp;
  }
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
