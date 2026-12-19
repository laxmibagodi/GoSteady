// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:my_app_client/my_app_client.dart';

import 'client.dart';
import 'screens/admin_screen.dart';
import 'screens/commuter_shell.dart';
import 'screens/driver_shell.dart';
import 'screens/intro_splash_screen.dart';
import 'screens/onboarding_screen.dart';
import 'state/ridesure_controller.dart';
import 'theme/gosteady_themes.dart';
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
    return ListenableBuilder(
      listenable: _controller,
      builder: (context, _) {
        final role = _controller.profile?.role;
        final theme = switch (role) {
          UserRole.driver => GoSteadyThemes.driverTheme(),
          UserRole.passenger => GoSteadyThemes.commuterTheme(),
          UserRole.admin => GoSteadyThemes.adminDarkTheme(),
          null => RideSureTheme.light(),
        };

        Widget home;
        if (_showIntro) {
          home = IntroSplashScreen(
            onFinished: () {
              if (mounted) setState(() => _showIntro = false);
            },
          );
        } else if (!_controller.isAuthenticated) {
          home = OnboardingScreen(controller: _controller);
        } else if (_controller.isBusy && _controller.profile == null) {
          home = const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        } else if (_controller.profile == null) {
          home = ProfileSetupScreen(controller: _controller);
        } else {
          void replay() {
            if (mounted) setState(() => _showIntro = true);
          }
          home = switch (role) {
            UserRole.driver => DriverShell(
              controller: _controller,
              onReplayIntro: replay,
            ),
            UserRole.admin => AdminScreen(
              controller: _controller,
              onReplayIntro: replay,
            ),
            _ => CommuterShell(
              controller: _controller,
              onReplayIntro: replay,
            ),
          };
        }

        return MaterialApp(
          title: 'GoSteady',
          debugShowCheckedModeBanner: false,
          theme: theme,
          themeAnimationDuration: Duration.zero,
          home: home,
        );
      },
    );
  }
}
