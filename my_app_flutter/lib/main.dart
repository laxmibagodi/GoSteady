// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'client.dart';
import 'screens/greetings_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const MyApp());
}

ThemeData _buildTheme(Brightness brightness) {
  final isDark = brightness == Brightness.dark;
  final background = isDark ? const Color(0xFF141210) : const Color(0xFFF6F2EA);
  final surface = isDark ? const Color(0xFF1E1B18) : const Color(0xFFFFFCF7);
  final onSurface = isDark ? const Color(0xFFF5F1E8) : const Color(0xFF171513);
  const accent = Color(0xFFE24A2B);

  final colorScheme = ColorScheme.fromSeed(
    seedColor: accent,
    brightness: brightness,
  ).copyWith(
    primary: accent,
    onPrimary: Colors.white,
    surface: surface,
    onSurface: onSurface,
    surfaceContainerHighest: background,
    secondary: isDark ? const Color(0xFF4FB8A8) : const Color(0xFF1F7A6E),
  );

  final baseText = isDark
      ? ThemeData.dark().textTheme
      : ThemeData.light().textTheme;

  return ThemeData(
    useMaterial3: true,
    colorScheme: colorScheme,
    scaffoldBackgroundColor: background,
    textTheme: GoogleFonts.dmSansTextTheme(baseText).apply(
      bodyColor: onSurface,
      displayColor: onSurface,
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hello World',
      debugShowCheckedModeBanner: false,
      theme: _buildTheme(Brightness.light),
      darkTheme: _buildTheme(Brightness.dark),
      themeMode: ThemeMode.system,
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: GreetingsScreen(),
      // To enable sign-in, wrap GreetingsScreen in SignInScreen here.
    );
  }
}
