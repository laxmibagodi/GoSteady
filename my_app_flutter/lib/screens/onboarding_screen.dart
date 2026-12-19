// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_app_client/my_app_client.dart';

import '../state/ridesure_controller.dart';
import '../theme/ridesure_theme.dart';
import '../widgets/cinematic_route_hero.dart';
import '../widgets/common_widgets.dart';

enum _AuthEntryMode { landing, signUp, logIn }

/// GoSteady Landing & Role-Based Email/Username + Password Authentication Screen.
/// Uses the crisp petrol-navy & light-slate reference theme with centered logo & taglines.
class OnboardingScreen extends StatefulWidget {
  final RideSureController controller;

  const OnboardingScreen({super.key, required this.controller});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  _AuthEntryMode _mode = _AuthEntryMode.landing;
  String _selectedRole = 'passenger'; // 'passenger' or 'driver'
  bool _isAdminLogin = false;
  bool _obscurePassword = true;
  String? _localError;

  final _identifierCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _usernameCtrl = TextEditingController();
  final _fullNameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();

  @override
  void dispose() {
    _identifierCtrl.dispose();
    _emailCtrl.dispose();
    _usernameCtrl.dispose();
    _fullNameCtrl.dispose();
    _phoneCtrl.dispose();
    _passwordCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  void _openMode(_AuthEntryMode mode, {bool admin = false}) {
    setState(() {
      _mode = mode;
      _isAdminLogin = admin;
      _localError = null;
    });
  }

  Future<void> _submitSignUp(RideSureController c) async {
    final email = _emailCtrl.text.trim();
    final username = _usernameCtrl.text.trim();
    final password = _passwordCtrl.text;
    final confirm = _confirmCtrl.text;
    if (username.length < 3) {
      setState(() => _localError = 'Username must be at least 3 characters.');
      return;
    }
    if (!email.contains('@')) {
      setState(() => _localError = 'Please enter a valid email address.');
      return;
    }
    if (password.length < 6) {
      setState(() => _localError = 'Password must be at least 6 characters.');
      return;
    }
    if (password != confirm) {
      setState(() => _localError = 'Passwords do not match.');
      return;
    }
    setState(() => _localError = null);
    await c.registerWithEmailPassword(
      email: email,
      username: username,
      password: password,
      roleKey: _selectedRole,
      fullName: _fullNameCtrl.text.trim().isEmpty
          ? username
          : _fullNameCtrl.text.trim(),
      phone: _phoneCtrl.text.trim().isEmpty ? null : _phoneCtrl.text.trim(),
    );
  }

  Future<void> _submitLogIn(RideSureController c) async {
    final id = _identifierCtrl.text.trim();
    final password = _passwordCtrl.text;
    if (id.isEmpty || password.isEmpty) {
      setState(
        () => _localError = 'Please enter your email or username and password.',
      );
      return;
    }
    setState(() => _localError = null);
    await c.loginWithEmailPassword(identifier: id, password: password);
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final width = MediaQuery.of(context).size.width;
    final isWide = width >= 860;
    final errorMsg = _localError ?? c.errorMessage;

    return Scaffold(
      backgroundColor: RideSureColors.background,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: isWide ? 40 : 18,
              vertical: isWide ? 28 : 18,
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: isWide ? 1100 : 500),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Centered GoSteady Logo & Taglines
                  Center(
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(color: RideSureColors.border),
                            boxShadow: [
                              BoxShadow(
                                color: RideSureColors.navy.withValues(alpha: 0.06),
                                blurRadius: 20,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: const GoSteadyLogo(height: 70),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Same route. Same time. Reliable squad.',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.plusJakartaSans(
                            color: RideSureColors.navy,
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Find your people. Share your route. Never get stranded.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: RideSureColors.textSecondary,
                            fontSize: 12.5,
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
                              onSignUp: () => _openMode(_AuthEntryMode.signUp),
                              onLogIn: () => _openMode(_AuthEntryMode.logIn),
                            ),
                          ),
                          const SizedBox(width: 28),
                          const Expanded(
                            flex: 5,
                            child: CinematicRouteHero(height: 360),
                          ),
                        ],
                      )
                    else ...[
                      Center(child: _HeroCopyBlock(centered: true)),
                      const SizedBox(height: 16),
                      const CinematicRouteHero(height: 195),
                      const SizedBox(height: 18),
                      _LandingActionButtons(
                        isBusy: c.isBusy,
                        onSignUp: () => _openMode(_AuthEntryMode.signUp),
                        onLogIn: () => _openMode(_AuthEntryMode.logIn),
                      ),
                      const SizedBox(height: 16),
                      const Center(child: _FeatureHighlightsStrip()),
                    ],
                    const SizedBox(height: 18),
                    Center(
                      child: TextButton.icon(
                        onPressed: () =>
                            _openMode(_AuthEntryMode.logIn, admin: true),
                        icon: const Icon(
                          Icons.shield_outlined,
                          size: 15,
                          color: RideSureColors.textSecondary,
                        ),
                        label: const Text(
                          'Admin Access',
                          style: TextStyle(
                            color: RideSureColors.textSecondary,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                  ] else ...[
                    Row(
                      children: [
                        TextButton.icon(
                          onPressed: () => _openMode(_AuthEntryMode.landing),
                          icon: const Icon(Icons.arrow_back_rounded, size: 18),
                          label: const Text('Back'),
                        ),
                        const Spacer(),
                        StatusPill(
                          label: _isAdminLogin
                              ? 'ADMIN LOGIN'
                              : _mode == _AuthEntryMode.signUp
                              ? 'CREATE ACCOUNT'
                              : 'MEMBER LOGIN',
                          color: RideSureColors.navy,
                          backgroundColor: RideSureColors.surfaceMuted,
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: RideSureColors.border),
                      ),
                      child: _mode == _AuthEntryMode.signUp
                          ? Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Text(
                                  'Create your GoSteady account',
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w800,
                                    color: RideSureColors.navy,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                const Text(
                                  'Stored in PostgreSQL. Choose your role and sign in anytime with your username/email and password.',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: RideSureColors.textSecondary,
                                  ),
                                ),
                                const SizedBox(height: 14),
                                const Text(
                                  'Select your role',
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
                                          selected: _selectedRole == 'passenger',
                                          onTap: () => setState(
                                            () => _selectedRole = 'passenger',
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        child: _SegmentButton(
                                          label: 'Driver',
                                          selected: _selectedRole == 'driver',
                                          onTap: () => setState(
                                            () => _selectedRole = 'driver',
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 12),
                                TextField(
                                  controller: _usernameCtrl,
                                  decoration: const InputDecoration(
                                    labelText: 'Username',
                                    prefixIcon: Icon(Icons.alternate_email_rounded),
                                  ),
                                ),
                                const SizedBox(height: 10),
                                TextField(
                                  controller: _fullNameCtrl,
                                  decoration: const InputDecoration(
                                    labelText: 'Full Name',
                                    prefixIcon: Icon(Icons.person_outline_rounded),
                                  ),
                                ),
                                const SizedBox(height: 10),
                                TextField(
                                  controller: _emailCtrl,
                                  keyboardType: TextInputType.emailAddress,
                                  decoration: const InputDecoration(
                                    labelText: 'Email Address',
                                    prefixIcon: Icon(Icons.email_outlined),
                                  ),
                                ),
                                const SizedBox(height: 10),
                                TextField(
                                  controller: _phoneCtrl,
                                  keyboardType: TextInputType.phone,
                                  decoration: const InputDecoration(
                                    labelText: 'Phone Number (optional)',
                                    prefixIcon: Icon(Icons.phone_outlined),
                                  ),
                                ),
                                const SizedBox(height: 10),
                                TextField(
                                  controller: _passwordCtrl,
                                  obscureText: _obscurePassword,
                                  decoration: InputDecoration(
                                    labelText: 'Password',
                                    prefixIcon: const Icon(Icons.lock_outline_rounded),
                                    suffixIcon: IconButton(
                                      icon: Icon(
                                        _obscurePassword
                                            ? Icons.visibility_outlined
                                            : Icons.visibility_off_outlined,
                                      ),
                                      onPressed: () => setState(
                                        () => _obscurePassword = !_obscurePassword,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 10),
                                TextField(
                                  controller: _confirmCtrl,
                                  obscureText: _obscurePassword,
                                  decoration: const InputDecoration(
                                    labelText: 'Confirm Password',
                                    prefixIcon: Icon(Icons.lock_reset_rounded),
                                  ),
                                ),
                                const SizedBox(height: 16),
                                FilledButton(
                                  onPressed: c.isBusy
                                      ? null
                                      : () => _submitSignUp(c),
                                  child: c.isBusy
                                      ? const SizedBox(
                                          height: 18,
                                          width: 18,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            color: Colors.white,
                                          ),
                                        )
                                      : Text(
                                          'Create ${_selectedRole == 'driver' ? 'Driver' : 'Commuter'} Account',
                                        ),
                                ),
                                const SizedBox(height: 8),
                                TextButton(
                                  onPressed: () =>
                                      _openMode(_AuthEntryMode.logIn),
                                  child: const Text(
                                    'Already registered? Log in with username/email & password',
                                  ),
                                ),
                              ],
                            )
                          : Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Text(
                                  _isAdminLogin
                                      ? 'Provisioned Admin Login'
                                      : 'Welcome back to GoSteady',
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w800,
                                    color: RideSureColors.navy,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  _isAdminLogin
                                      ? 'Enter your provisioned admin email/username and password.'
                                      : 'Log in with your registered username or email and password.',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: RideSureColors.textSecondary,
                                  ),
                                ),
                                const SizedBox(height: 14),
                                TextField(
                                  controller: _identifierCtrl,
                                  decoration: const InputDecoration(
                                    labelText: 'Email or Username',
                                    prefixIcon: Icon(Icons.person_outline_rounded),
                                  ),
                                ),
                                const SizedBox(height: 10),
                                TextField(
                                  controller: _passwordCtrl,
                                  obscureText: _obscurePassword,
                                  decoration: InputDecoration(
                                    labelText: 'Password',
                                    prefixIcon: const Icon(Icons.lock_outline_rounded),
                                    suffixIcon: IconButton(
                                      icon: Icon(
                                        _obscurePassword
                                            ? Icons.visibility_outlined
                                            : Icons.visibility_off_outlined,
                                      ),
                                      onPressed: () => setState(
                                        () => _obscurePassword = !_obscurePassword,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 16),
                                FilledButton(
                                  onPressed: c.isBusy
                                      ? null
                                      : () => _submitLogIn(c),
                                  child: c.isBusy
                                      ? const SizedBox(
                                          height: 18,
                                          width: 18,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            color: Colors.white,
                                          ),
                                        )
                                      : const Text('Log In'),
                                ),
                                if (!_isAdminLogin) ...[
                                  const SizedBox(height: 8),
                                  TextButton(
                                    onPressed: () =>
                                        _openMode(_AuthEntryMode.signUp),
                                    child: const Text(
                                      'New to GoSteady? Sign up as Commuter or Driver',
                                    ),
                                  ),
                                ],
                              ],
                            ),
                    ),
                  ],

                  if (errorMsg != null) ...[
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: RideSureColors.emergencySoft,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: RideSureColors.emergency.withValues(alpha: 0.35),
                        ),
                      ),
                      child: Text(
                        errorMsg,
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

class _HeroCopyBlock extends StatelessWidget {
  final bool centered;
  const _HeroCopyBlock({this.centered = false});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 550),
      curve: Curves.easeOutCubic,
      builder: (context, t, child) {
        return Opacity(
          opacity: t,
          child: Transform.translate(
            offset: Offset(0, (1 - t) * 14),
            child: child,
          ),
        );
      },
      child: Column(
        crossAxisAlignment:
            centered ? CrossAxisAlignment.center : CrossAxisAlignment.start,
        children: [
          Text(
            'Your daily commute.\nReimagined.',
            textAlign: centered ? TextAlign.center : TextAlign.start,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 30,
              height: 1.1,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.8,
              color: RideSureColors.navy,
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
        const _HeroCopyBlock(),
        const SizedBox(height: 20),
        _LandingActionButtons(
          isBusy: isBusy,
          onSignUp: onSignUp,
          onLogIn: onLogIn,
        ),
        const SizedBox(height: 18),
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
              backgroundColor: RideSureColors.navy,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            onPressed: isBusy ? null : onSignUp,
            icon: const Icon(Icons.person_add_alt_1_rounded, size: 18),
            label: const Text(
              'Sign Up',
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: RideSureColors.navy,
              backgroundColor: Colors.white,
              side: const BorderSide(color: RideSureColors.navy, width: 1.4),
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
    (Icons.psychology_alt_rounded, 'Predictive Intelligence'),
    (Icons.bolt_rounded, 'Zero-Stranding Engine'),
    (Icons.verified_user_rounded, 'TrustPass'),
    (Icons.my_location_rounded, 'Live Ride Coordination'),
  ];

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 8,
      runSpacing: 8,
      children: _items
          .map(
            (item) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(99),
                border: Border.all(color: RideSureColors.border),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(item.$1, size: 14, color: RideSureColors.navy),
                  const SizedBox(width: 6),
                  Text(
                    item.$2,
                    style: const TextStyle(
                      color: RideSureColors.navy,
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
