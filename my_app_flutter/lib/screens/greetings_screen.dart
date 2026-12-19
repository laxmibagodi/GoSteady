// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../client.dart';

class GreetingsScreen extends StatefulWidget {
  final Future<void> Function()? onSignOut;
  const GreetingsScreen({super.key, this.onSignOut});

  @override
  State<GreetingsScreen> createState() => _GreetingsScreenState();
}

class _GreetingsScreenState extends State<GreetingsScreen>
    with SingleTickerProviderStateMixin {
  final _nameController = TextEditingController(text: 'World');
  late final AnimationController _entranceController;
  late final Animation<double> _fadeIn;
  late final Animation<Offset> _slideUp;

  String _headline = 'Hello World';
  String? _serverAuthor;
  DateTime? _serverTimestamp;
  String? _errorMessage;
  bool _isLoading = false;
  int _greetingCount = 0;

  @override
  void initState() {
    super.initState();
    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _fadeIn = CurvedAnimation(
      parent: _entranceController,
      curve: Curves.easeOutCubic,
    );
    _slideUp = Tween<Offset>(
      begin: const Offset(0, 0.06),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: Curves.easeOutCubic,
      ),
    );
    _entranceController.forward();
    _fetchGreeting();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _entranceController.dispose();
    super.dispose();
  }

  Future<void> _fetchGreeting() async {
    final trimmed = _nameController.text.trim();
    final name = trimmed.isEmpty ? 'World' : trimmed;

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final result = await client.greeting.hello(name);
      if (!mounted) return;
      setState(() {
        _headline = result.message;
        _serverAuthor = result.author;
        _serverTimestamp = result.timestamp;
        _greetingCount += 1;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage = 'Could not reach the server yet.';
        _isLoading = false;
      });
    }
  }

  String _formatTime(DateTime time) {
    final local = time.toLocal();
    final hh = local.hour.toString().padLeft(2, '0');
    final mm = local.minute.toString().padLeft(2, '0');
    final ss = local.second.toString().padLeft(2, '0');
    return '$hh:$mm:$ss';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final subtleInk = colors.onSurface.withValues(alpha: 0.58);
    final hairline = colors.onSurface.withValues(alpha: isDark ? 0.12 : 0.10);
    final connected = _serverAuthor != null && _errorMessage == null;

    return Stack(
      children: [
        // Subtle editorial backdrop glow & geometric corner lines
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: const Alignment(0.75, -0.85),
                radius: 1.25,
                colors: [
                  colors.primary.withValues(alpha: isDark ? 0.18 : 0.10),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),
        Positioned.fill(
          child: CustomPaint(
            painter: _BackdropGridPainter(color: hairline),
          ),
        ),
        SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 32),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 460),
                child: FadeTransition(
                  opacity: _fadeIn,
                  child: SlideTransition(
                    position: _slideUp,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Status row
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _StatusPill(
                              connected: connected,
                              hasError: _errorMessage != null,
                              label: _isLoading
                                  ? 'Connecting...'
                                  : connected
                                  ? 'Live from ${_serverAuthor!}'
                                  : _errorMessage != null
                                  ? 'Offline'
                                  : 'Starting up',
                            ),
                            if (widget.onSignOut != null)
                              TextButton(
                                onPressed: widget.onSignOut,
                                child: const Text('Sign out'),
                              ),
                          ],
                        ),
                        const SizedBox(height: 36),

                        // Expressive editorial headline
                        Text(
                          'YOUR FIRST SERVERPOD APP',
                          style: GoogleFonts.jetBrainsMono(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 1.8,
                            color: subtleInk,
                          ),
                        ),
                        const SizedBox(height: 14),
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 300),
                          switchInCurve: Curves.easeOutCubic,
                          transitionBuilder: (child, animation) =>
                              FadeTransition(
                                opacity: animation,
                                child: SlideTransition(
                                  position: Tween<Offset>(
                                    begin: const Offset(0, 0.08),
                                    end: Offset.zero,
                                  ).animate(animation),
                                  child: child,
                                ),
                              ),
                          child: RichText(
                            key: ValueKey(_headline),
                            text: TextSpan(
                              style: GoogleFonts.fraunces(
                                fontSize: 52,
                                height: 1.04,
                                fontWeight: FontWeight.w600,
                                letterSpacing: -1.4,
                                color: colors.onSurface,
                              ),
                              children: [
                                TextSpan(text: _headline),
                                TextSpan(
                                  text: '.',
                                  style: TextStyle(color: colors.primary),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'This live preview is running in Serverpod App Studio and talking straight to your backend.',
                          style: theme.textTheme.bodyLarge?.copyWith(
                            height: 1.5,
                            color: subtleInk,
                          ),
                        ),
                        const SizedBox(height: 36),

                        // Interactive greeting card
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: colors.surface,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: hairline),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(
                                  alpha: isDark ? 0.28 : 0.05,
                                ),
                                blurRadius: 28,
                                offset: const Offset(0, 14),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Text(
                                'Personalize your greeting',
                                style: theme.textTheme.labelLarge?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 12),
                              TextField(
                                controller: _nameController,
                                onSubmitted: (_) => _fetchGreeting(),
                                textInputAction: TextInputAction.send,
                                decoration: InputDecoration(
                                  hintText: 'Enter a name (e.g. World)',
                                  filled: true,
                                  fillColor: colors.surfaceContainerHighest,
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 14,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(color: hairline),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(color: hairline),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(
                                      color: colors.primary,
                                      width: 1.5,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 14),
                              FilledButton.icon(
                                onPressed: _isLoading ? null : _fetchGreeting,
                                style: FilledButton.styleFrom(
                                  backgroundColor: colors.primary,
                                  foregroundColor: colors.onPrimary,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 15,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                icon: _isLoading
                                    ? SizedBox(
                                        width: 16,
                                        height: 16,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: colors.onPrimary,
                                        ),
                                      )
                                    : const Icon(
                                        Icons.waving_hand_rounded,
                                        size: 18,
                                      ),
                                label: Text(
                                  _isLoading ? 'Sending...' : 'Say hello',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 15,
                                  ),
                                ),
                              ),
                              if (_errorMessage != null) ...[
                                const SizedBox(height: 12),
                                Text(
                                  _errorMessage!,
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: colors.error,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),

                        // Footer metadata
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              _serverTimestamp != null
                                  ? 'Updated ${_formatTime(_serverTimestamp!)}'
                                  : 'Waiting for response',
                              style: GoogleFonts.jetBrainsMono(
                                fontSize: 11,
                                color: subtleInk,
                              ),
                            ),
                            Text(
                              _greetingCount == 1
                                  ? '1 greeting sent'
                                  : '$_greetingCount greetings sent',
                              style: GoogleFonts.jetBrainsMono(
                                fontSize: 11,
                                color: subtleInk,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _StatusPill extends StatelessWidget {
  final bool connected;
  final bool hasError;
  final String label;

  const _StatusPill({
    required this.connected,
    required this.hasError,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final dotColor = hasError
        ? colors.error
        : connected
        ? colors.secondary
        : colors.primary;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: colors.onSurface.withValues(alpha: 0.12),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: dotColor,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            label,
            style: GoogleFonts.jetBrainsMono(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: colors.onSurface.withValues(alpha: 0.85),
            ),
          ),
        ],
      ),
    );
  }
}

class _BackdropGridPainter extends CustomPainter {
  final Color color;

  const _BackdropGridPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1;

    const spacing = 48.0;
    for (double x = spacing; x < size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = spacing; y < size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant _BackdropGridPainter oldDelegate) =>
      oldDelegate.color != color;
}
