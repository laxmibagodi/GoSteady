// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_app_client/my_app_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart'
    hide UserProfile;

import '../client.dart';
import '../state/ridesure_controller.dart';
import '../theme/ridesure_theme.dart';
import '../widgets/common_widgets.dart';

class OnboardingScreen extends StatefulWidget {
  final RideSureController controller;

  const OnboardingScreen({super.key, required this.controller});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  bool _showEmailAuth = false;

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
              constraints: const BoxConstraints(maxWidth: 460),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Brand Hero Card
                  Container(
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      color: RideSureColors.navy,
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: RideSureColors.mobility,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(
                                Icons.shield_rounded,
                                color: Colors.white,
                                size: 22,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              'RideSure',
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                              ),
                            ),
                            const Spacer(),
                            const StatusPill(
                              label: 'SDG 11',
                              color: Color(0xFF6EE7B7),
                              backgroundColor: Color(0xFF064E3B),
                              icon: Icons.eco_rounded,
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        Text(
                          'Never Get Stranded.\nCommute Together.',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 26,
                            height: 1.15,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          'AI-powered commuter reliability network with instant Zero-Stranding recovery when a confirmed ride cancels.',
                          style: TextStyle(
                            fontSize: 13,
                            height: 1.45,
                            color: Color(0xFFCBD5E1),
                          ),
                        ),
                        const SizedBox(height: 18),
                        const Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            _HeroFeatureChip(
                              icon: Icons.bolt_rounded,
                              label: 'Zero-Stranding',
                            ),
                            _HeroFeatureChip(
                              icon: Icons.groups_rounded,
                              label: 'Rescue Groups',
                            ),
                            _HeroFeatureChip(
                              icon: Icons.verified_user_rounded,
                              label: 'TrustScore',
                            ),
                            _HeroFeatureChip(
                              icon: Icons.mic_rounded,
                              label: 'Voice AI',
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),

                  // Toggle between Demo Accounts and real Email Auth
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
                            label: 'Demo Access',
                            selected: !_showEmailAuth,
                            onTap: () => setState(() => _showEmailAuth = false),
                          ),
                        ),
                        Expanded(
                          child: _SegmentButton(
                            label: 'Email Sign-In',
                            selected: _showEmailAuth,
                            onTap: () => setState(() => _showEmailAuth = true),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),

                  if (!_showEmailAuth) ...[
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: RideSureColors.surface,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: RideSureColors.border),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Expanded(
                                child: Text(
                                  'Quick Demo Sign-In',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                    color: RideSureColors.navy,
                                  ),
                                ),
                              ),
                              StatusPill(
                                label: 'DEV ONLY',
                                color: RideSureColors.amber,
                                backgroundColor: RideSureColors.amberSoft,
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Uses real Serverpod auth tokens bound to seeded demo accounts on PostgreSQL.',
                            style: TextStyle(
                              fontSize: 12,
                              color: RideSureColors.textSecondary,
                            ),
                          ),
                          const SizedBox(height: 14),
                          _DemoRoleTile(
                            name: 'Aarav Kulkarni',
                            roleLabel: 'Passenger • College Commuter',
                            email: 'aarav.passenger@ridesure.demo',
                            icon: Icons.person_rounded,
                            accent: RideSureColors.mobility,
                            isBusy: c.isBusy,
                            onTap: () => c.demoSignIn('passenger'),
                          ),
                          const SizedBox(height: 10),
                          _DemoRoleTile(
                            name: 'Priya Sharma',
                            roleLabel: 'Driver • Morning College Express',
                            email: 'priya.driver@ridesure.demo',
                            icon: Icons.directions_car_rounded,
                            accent: RideSureColors.emerald,
                            isBusy: c.isBusy,
                            onTap: () => c.demoSignIn('driver'),
                          ),
                          const SizedBox(height: 10),
                          _DemoRoleTile(
                            name: 'Rohan Nair',
                            roleLabel: 'Admin • Ops & SDG 11 Analytics',
                            email: 'rohan.admin@ridesure.demo',
                            icon: Icons.admin_panel_settings_rounded,
                            accent: RideSureColors.aiViolet,
                            isBusy: c.isBusy,
                            onTap: () => c.demoSignIn('admin'),
                          ),
                        ],
                      ),
                    ),
                  ] else ...[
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
                  const SizedBox(height: 14),
                  const Text(
                    'Aligned with UN SDG 11.2 (Accessible Shared Transport) & 11.6 (Lower Urban Emissions).',
                    style: TextStyle(
                      fontSize: 11,
                      color: RideSureColors.textSecondary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class ProfileSetupScreen extends StatefulWidget {
  final RideSureController controller;

  const ProfileSetupScreen({super.key, required this.controller});

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  final _nameCtrl = TextEditingController();
  final _orgCtrl = TextEditingController(text: 'BMS Institute of Technology');
  final _homeCtrl = TextEditingController(text: 'Indiranagar Metro');
  final _destCtrl = TextEditingController(text: 'BMSIT Campus');
  final _timeCtrl = TextEditingController(text: '08:15');
  CommuterType _type = CommuterType.college;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _orgCtrl.dispose();
    _homeCtrl.dispose();
    _destCtrl.dispose();
    _timeCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    return Scaffold(
      appBar: AppBar(title: const Text('Complete Commuter Profile')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Set your daily corridor so the Zero-Stranding Engine can match compatible backup rides.',
              style: TextStyle(color: RideSureColors.textSecondary),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _nameCtrl,
              decoration: const InputDecoration(labelText: 'Full Name'),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<CommuterType>(
              initialValue: _type,
              decoration: const InputDecoration(labelText: 'Commuter Type'),
              items: const [
                DropdownMenuItem(
                  value: CommuterType.college,
                  child: Text('College Commuter'),
                ),
                DropdownMenuItem(
                  value: CommuterType.office,
                  child: Text('Office Commuter'),
                ),
                DropdownMenuItem(
                  value: CommuterType.other,
                  child: Text('Other Regular Route'),
                ),
              ],
              onChanged: (v) {
                if (v != null) setState(() => _type = v);
              },
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _orgCtrl,
              decoration: const InputDecoration(
                labelText: 'College / Organization',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _homeCtrl,
              decoration: const InputDecoration(labelText: 'Home Pickup Area'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _destCtrl,
              decoration: const InputDecoration(labelText: 'Destination'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _timeCtrl,
              decoration: const InputDecoration(
                labelText: 'Preferred Departure Time (HH:MM)',
              ),
            ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: c.isBusy
                  ? null
                  : () {
                      if (_nameCtrl.text.trim().isEmpty) {
                        showRideSureToast(
                          context,
                          'Please enter your name.',
                          isError: true,
                        );
                        return;
                      }
                      c.upsertProfile(
                        fullName: _nameCtrl.text,
                        commuterType: _type,
                        organization: _orgCtrl.text,
                        homeLabel: _homeCtrl.text,
                        destinationLabel: _destCtrl.text,
                        preferredDepartureTime: _timeCtrl.text,
                      );
                    },
              child: const Text('Save & Enter RideSure'),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeroFeatureChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _HeroFeatureChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: const Color(0xFF7DD3FC)),
          const SizedBox(width: 5),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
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

class _DemoRoleTile extends StatelessWidget {
  final String name;
  final String roleLabel;
  final String email;
  final IconData icon;
  final Color accent;
  final bool isBusy;
  final VoidCallback onTap;

  const _DemoRoleTile({
    required this.name,
    required this.roleLabel,
    required this.email,
    required this.icon,
    required this.accent,
    required this.isBusy,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: isBusy ? null : onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: RideSureColors.background,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: RideSureColors.border),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: accent.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, size: 20, color: accent),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                      color: RideSureColors.navy,
                    ),
                  ),
                  Text(
                    roleLabel,
                    style: const TextStyle(
                      fontSize: 12,
                      color: RideSureColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_rounded,
              size: 18,
              color: isBusy ? RideSureColors.border : accent,
            ),
          ],
        ),
      ),
    );
  }
}
