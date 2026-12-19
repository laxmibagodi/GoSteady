// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'client.dart';
import 'screens/onboarding_screen.dart';
import 'screens/ridesure_shell.dart';
import 'state/ridesure_controller.dart';
import 'theme/ridesure_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const RideSureApp());
}

class RideSureApp extends StatefulWidget {
  const RideSureApp({super.key});

  @override
  State<RideSureApp> createState() => _RideSureAppState();
}

class _RideSureAppState extends State<RideSureApp> {
  late final RideSureController _controller;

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
      title: 'RideSure',
      debugShowCheckedModeBanner: false,
      theme: RideSureTheme.light(),
      home: ListenableBuilder(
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
          return RideSureShell(controller: _controller);
        },
      ),
    );
  }
}
