import 'dart:async';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:video_player/video_player.dart';

import '../theme/ridesure_theme.dart';
import '../widgets/common_widgets.dart';

enum _IntroStage { video, logo }

/// Cinematic GoSteady launch sequence:
/// App launch -> Intro video (with Skip & Mute/Unmute) -> Official GoSteady
/// logo transition -> Onboarding / Home.
class IntroSplashScreen extends StatefulWidget {
  final VoidCallback onFinished;

  const IntroSplashScreen({super.key, required this.onFinished});

  static const String videoAsset = 'assets/videos/gosteady_intro.mp4';

  @override
  State<IntroSplashScreen> createState() => _IntroSplashScreenState();
}

class _IntroSplashScreenState extends State<IntroSplashScreen>
    with SingleTickerProviderStateMixin {
  _IntroStage _stage = _IntroStage.video;
  VideoPlayerController? _videoController;
  bool _videoReady = false;
  bool _videoFailed = false;
  bool _isMuted = true;
  bool _finished = false;
  Timer? _initTimeout;
  Timer? _logoTimer;

  late final AnimationController _logoAnim;
  late final Animation<double> _logoFade;
  late final Animation<double> _logoScale;

  @override
  void initState() {
    super.initState();
    _logoAnim = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
    );
    _logoFade = CurvedAnimation(parent: _logoAnim, curve: Curves.easeOutCubic);
    _logoScale = Tween<double>(begin: 0.90, end: 1.0).animate(
      CurvedAnimation(parent: _logoAnim, curve: Curves.easeOutBack),
    );
    _initVideo();
  }

  Future<void> _initVideo() async {
    _initTimeout = Timer(const Duration(seconds: 4), () {
      if (!_videoReady && mounted && _stage == _IntroStage.video) {
        _enterLogoStage();
      }
    });

    try {
      final ctrl = VideoPlayerController.asset(IntroSplashScreen.videoAsset);
      _videoController = ctrl;
      await ctrl.initialize();
      if (!mounted) return;

      // Muted autoplay ensures smooth playback across Web browsers & mobile.
      await ctrl.setVolume(0.0);
      await ctrl.setLooping(false);
      ctrl.addListener(_onVideoTick);
      await ctrl.play();

      _initTimeout?.cancel();
      if (!mounted) return;
      setState(() => _videoReady = true);
    } catch (_) {
      _initTimeout?.cancel();
      if (!mounted) return;
      setState(() => _videoFailed = true);
      _enterLogoStage();
    }
  }

  void _onVideoTick() {
    final ctrl = _videoController;
    if (ctrl == null || !mounted || _stage != _IntroStage.video) return;
    final val = ctrl.value;
    if (val.hasError) {
      _enterLogoStage();
      return;
    }
    if (val.isInitialized &&
        val.duration > Duration.zero &&
        val.position >= val.duration - const Duration(milliseconds: 200)) {
      _enterLogoStage();
    }
  }

  void _enterLogoStage() {
    if (_stage == _IntroStage.logo || _finished) return;
    _initTimeout?.cancel();
    _videoController?.removeListener(_onVideoTick);
    _videoController?.pause();

    if (!mounted) return;
    setState(() => _stage = _IntroStage.logo);
    _logoAnim.forward();

    _logoTimer = Timer(const Duration(milliseconds: 1900), _complete);
  }

  void _toggleMute() {
    final ctrl = _videoController;
    if (ctrl == null) return;
    final nextMuted = !_isMuted;
    ctrl.setVolume(nextMuted ? 0.0 : 1.0);
    setState(() => _isMuted = nextMuted);
  }

  void _complete() {
    if (_finished) return;
    _finished = true;
    _initTimeout?.cancel();
    _logoTimer?.cancel();
    widget.onFinished();
  }

  @override
  void dispose() {
    _initTimeout?.cancel();
    _logoTimer?.cancel();
    _videoController?.removeListener(_onVideoTick);
    _videoController?.dispose();
    _logoAnim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _stage == _IntroStage.logo
          ? Colors.white
          : const Color(0xFF04152A),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 500),
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeInCubic,
        child: _stage == _IntroStage.logo
            ? _buildLogoStage()
            : _buildVideoStage(),
      ),
    );
  }

  Widget _buildVideoStage() {
    final ctrl = _videoController;
    return Stack(
      key: const ValueKey('intro_video'),
      fit: StackFit.expand,
      children: [
        if (_videoReady && ctrl != null)
          Center(
            child: AspectRatio(
              aspectRatio: ctrl.value.aspectRatio > 0
                  ? ctrl.value.aspectRatio
                  : 16 / 9,
              child: VideoPlayer(ctrl),
            ),
          )
        else
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (!_videoFailed)
                  const CircularProgressIndicator(
                    color: RideSureColors.emeraldBright,
                  ),
                const SizedBox(height: 14),
                Text(
                  'Loading GoSteady...',
                  style: GoogleFonts.plusJakartaSans(
                    color: Colors.white70,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

        // Subtle top & bottom gradient scrims for crisp control legibility
        const Positioned(
          top: 0,
          left: 0,
          right: 0,
          height: 96,
          child: IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0x9904152A), Colors.transparent],
                ),
              ),
            ),
          ),
        ),

        // Top bar: brand hint + Skip button
        SafeArea(
          child: Align(
            alignment: Alignment.topRight,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.black.withValues(alpha: 0.45),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                ),
                onPressed: _enterLogoStage,
                icon: const Icon(Icons.skip_next_rounded, size: 18),
                label: const Text('Skip'),
              ),
            ),
          ),
        ),

        // Bottom bar: Mute toggle & playback progress
        if (_videoReady && ctrl != null)
          SafeArea(
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton.filled(
                          style: IconButton.styleFrom(
                            backgroundColor: Colors.black.withValues(
                              alpha: 0.45,
                            ),
                            foregroundColor: Colors.white,
                          ),
                          onPressed: _toggleMute,
                          tooltip: _isMuted ? 'Unmute' : 'Mute',
                          icon: Icon(
                            _isMuted
                                ? Icons.volume_off_rounded
                                : Icons.volume_up_rounded,
                            size: 20,
                          ),
                        ),
                        Text(
                          'GoSteady',
                          style: GoogleFonts.plusJakartaSans(
                            color: Colors.white70,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.6,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(99),
                      child: VideoProgressIndicator(
                        ctrl,
                        allowScrubbing: false,
                        padding: EdgeInsets.zero,
                        colors: const VideoProgressColors(
                          playedColor: RideSureColors.emeraldBright,
                          bufferedColor: Colors.white24,
                          backgroundColor: Colors.white12,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildLogoStage() {
    return GestureDetector(
      key: const ValueKey('intro_logo'),
      onTap: _complete,
      behavior: HitTestBehavior.opaque,
      child: Container(
        color: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 28),
        child: Center(
          child: FadeTransition(
            opacity: _logoFade,
            child: ScaleTransition(
              scale: _logoScale,
              child: const Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  GoSteadyLogo(height: 220),
                  SizedBox(height: 24),
                  SizedBox(
                    width: 28,
                    height: 28,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.5,
                      color: RideSureColors.emerald,
                    ),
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
