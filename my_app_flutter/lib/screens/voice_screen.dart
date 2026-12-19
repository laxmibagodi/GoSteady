// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../state/ridesure_controller.dart';
import '../theme/ridesure_theme.dart';
import '../widgets/common_widgets.dart';

/// Voice Assistant UI backed by the Gnani Voice AI provider adapter.
/// Explicitly labelled when running in `gnani-dev-fallback` demo mode.
class VoiceScreen extends StatefulWidget {
  final RideSureController controller;

  const VoiceScreen({super.key, required this.controller});

  @override
  State<VoiceScreen> createState() => _VoiceScreenState();
}

class _VoiceScreenState extends State<VoiceScreen> {
  final _inputCtrl = TextEditingController();
  bool _isListening = false;
  String _selectedLocale = 'en-IN';

  static const _quickPrompts = [
    'Find me a ride to college tomorrow morning.',
    'Is my driver on the way?',
    'My driver cancelled. Find another ride.',
    'Show my backup commute group.',
    'Report a vehicle breakdown.',
    "What's my TrustScore?",
    'How much carbon emission have I helped avoid?',
  ];

  @override
  void dispose() {
    _inputCtrl.dispose();
    super.dispose();
  }

  Future<void> _send(String text, {bool confirmed = false}) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;
    _inputCtrl.clear();
    await widget.controller.sendVoiceCommand(
      trimmed,
      locale: _selectedLocale,
      confirmed: confirmed,
    );
    if (mounted) setState(() => _isListening = false);
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final last = c.lastVoiceResponse;
    final isLive = last != null && !last.isMockProvider;

    return Scaffold(
      appBar: AppBar(
        title: const Text('GoSteady Voice AI'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: StatusPill(
              label: isLive ? 'GNANI VACHANA LIVE' : 'GNANI VACHANA',
              color: isLive
                  ? RideSureColors.emerald
                  : RideSureColors.aiViolet,
              backgroundColor: isLive
                  ? RideSureColors.emeraldSoft
                  : RideSureColors.aiVioletSoft,
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // Adapter status & language selector (en-IN, hi-IN, kn-IN, te-IN)
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: RideSureColors.aiVioletSoft,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: RideSureColors.aiViolet.withValues(alpha: 0.25),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isLive
                            ? 'Live Gnani AI Vachana v3 connected (Timbre v3.0 TTS + Prisma v3.0 STT). Credentials stay strictly on the Serverpod backend.'
                            : 'Powered by IGnaniVoiceProvider (Gnani Vachana v3 configured server-side with automatic fallback to gnani-dev-fallback).',
                        style: const TextStyle(
                          fontSize: 11.5,
                          color: RideSureColors.navy,
                          height: 1.35,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 6,
                        children: [
                          for (final lang in const [
                            ('en-IN', 'English'),
                            ('hi-IN', 'हिन्दी'),
                            ('kn-IN', 'ಕನ್ನಡ'),
                            ('te-IN', 'తెలుగు'),
                          ])
                            ChoiceChip(
                              label: Text(
                                lang.$2,
                                style: const TextStyle(fontSize: 11),
                              ),
                              selected: _selectedLocale == lang.$1,
                              onSelected: (_) =>
                                  setState(() => _selectedLocale = lang.$1),
                              visualDensity: VisualDensity.compact,
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Animated microphone panel
                Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 24,
                    horizontal: 16,
                  ),
                  decoration: BoxDecoration(
                    color: RideSureColors.navy,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      InkWell(
                        onTap: () {
                          setState(() => _isListening = !_isListening);
                          if (_isListening) {
                            showRideSureToast(
                              context,
                              'Listening simulated in dev fallback — tap a prompt or type below.',
                            );
                          }
                        },
                        borderRadius: BorderRadius.circular(999),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          width: _isListening ? 86 : 74,
                          height: _isListening ? 86 : 74,
                          decoration: BoxDecoration(
                            color: _isListening
                                ? RideSureColors.aiViolet
                                : RideSureColors.mobility,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color:
                                    (_isListening
                                            ? RideSureColors.aiViolet
                                            : RideSureColors.mobility)
                                        .withValues(alpha: 0.45),
                                blurRadius: _isListening ? 24 : 14,
                              ),
                            ],
                          ),
                          child: Icon(
                            _isListening
                                ? Icons.graphic_eq_rounded
                                : Icons.mic_rounded,
                            color: Colors.white,
                            size: 34,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        c.isBusy
                            ? 'Processing command...'
                            : _isListening
                            ? 'Listening — choose a prompt or type'
                            : 'Tap microphone or try a quick command',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 13.5,
                        ),
                      ),
                    ],
                  ),
                ),

                // Latest response & confirmation card
                if (last != null) ...[
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: RideSureColors.surface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: last.requiresConfirmation
                            ? RideSureColors.amber
                            : RideSureColors.aiViolet.withValues(alpha: 0.3),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            StatusPill(
                              label: last.intent.name.toUpperCase(),
                              color: RideSureColors.aiViolet,
                              backgroundColor: RideSureColors.aiVioletSoft,
                            ),
                            const Spacer(),
                            Text(
                              last.providerName,
                              style: GoogleFonts.jetBrainsMono(
                                fontSize: 10.5,
                                color: RideSureColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '"${last.transcript}"',
                          style: const TextStyle(
                            fontSize: 12.5,
                            fontStyle: FontStyle.italic,
                            color: RideSureColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          last.responseText,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: RideSureColors.navy,
                            height: 1.4,
                          ),
                        ),
                        if (last.requiresConfirmation) ...[
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              FilledButton.icon(
                                style: FilledButton.styleFrom(
                                  backgroundColor: RideSureColors.emergency,
                                ),
                                onPressed: () =>
                                    _send(last.transcript, confirmed: true),
                                icon: const Icon(Icons.check_rounded, size: 16),
                                label: const Text('Confirm Action'),
                              ),
                              const SizedBox(width: 8),
                              OutlinedButton(
                                onPressed: () => showRideSureToast(
                                  context,
                                  'Action cancelled.',
                                ),
                                child: const Text('Cancel'),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                ],

                const SizedBox(height: 16),
                const SectionHeader(title: 'Try a Voice Command'),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _quickPrompts
                      .map(
                        (p) => ActionChip(
                          label: Text(
                            p,
                            style: const TextStyle(fontSize: 12),
                          ),
                          backgroundColor: RideSureColors.surface,
                          side: const BorderSide(color: RideSureColors.border),
                          onPressed: c.isBusy ? null : () => _send(p),
                        ),
                      )
                      .toList(),
                ),

                if (c.voiceHistory.isNotEmpty) ...[
                  const SizedBox(height: 18),
                  const SectionHeader(title: 'Recent Voice Metadata'),
                  const SizedBox(height: 8),
                  ...c.voiceHistory.take(5).map(
                        (h) => Container(
                          margin: const EdgeInsets.only(bottom: 8),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: RideSureColors.surface,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: RideSureColors.border),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                h.transcript,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 12.5,
                                  color: RideSureColors.navy,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                h.responseText,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: RideSureColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                ],
              ],
            ),
          ),

          // Transcript composer
          SafeArea(
            top: false,
            child: Container(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
              decoration: const BoxDecoration(
                color: RideSureColors.surface,
                border: Border(top: BorderSide(color: RideSureColors.border)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _inputCtrl,
                      onSubmitted: (v) => _send(v),
                      decoration: const InputDecoration(
                        hintText: 'Speak or type a GoSteady command...',
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filled(
                    style: IconButton.styleFrom(
                      backgroundColor: RideSureColors.aiViolet,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: c.isBusy ? null : () => _send(_inputCtrl.text),
                    icon: const Icon(Icons.send_rounded),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
