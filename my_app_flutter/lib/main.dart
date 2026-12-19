// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'client.dart';
import 'screens/intro_splash_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/ridesure_shell.dart';
import 'state/ridesure_controller.dart';
import 'theme/ridesure_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const GoSteadyApp());
}

class GoSteadyApp extends StatefulWidget {
  const GoSteadyApp({super.key});

  @override
  State<GoSteadyApp> createState() => _GoSteadyAppState();
}

class _GoSteadyAppState extends State<GoSteadyApp> {
  late final RideSureController _controller;
  bool _showIntro = true;

  @override
  void initState() {
    super.initState();
    _controller = RideSureController();
    _controller.initialize();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GoSteady',
      debugShowCheckedModeBanner: false,
      theme: RideSureTheme.light(),
      home: _showIntro
          ? IntroSplashScreen(
              onFinished: () {
                if (mounted) setState(() => _showIntro = false);
              },
            )
          : ListenableBuilder(
              listenable: _controller,
              builder: (context, _) {
                if (!_controller.isAuthenticated) {
                  return OnboardingScreen(controller: _controller);
                }
                if (_controller.isBusy && _controller.profile == null) {
                  return const Scaffold(
                    body: Center(child: CircularProgressIndicator()),
                  );
                }
                if (_controller.profile == null) {
                  return ProfileSetupScreen(controller: _controller);
                }
                return RideSureShell(
                  controller: _controller,
                  onReplayIntro: () => setState(() => _showIntro = true),
                );
              },
            ),
    );
  }
}
