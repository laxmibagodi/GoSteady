import 'dart:convert';

import 'package:serverpod/serverpod.dart';

import '../adapters/provider_registry.dart';
import '../auth/auth_guard.dart';
import '../generated/protocol.dart';
import '../services/voice_assistant_service.dart';

/// Authenticated Voice Assistant endpoint backed by the live Gnani Vachana v3
/// adapter (with automatic `gnani-dev-fallback` when credentials are absent).
class VoiceEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<VoiceCommandResponse> sendCommand(
    Session session, {
    required String transcript,
    String locale = 'en-IN',
    bool confirmed = false,
  }) async {
    final user = await AuthGuard.requireProfile(session);
    final gnani = ProviderRegistry.gnani(session);
    final service = VoiceAssistantService(provider: gnani);
    final response = await service.processCommand(
      session,
      user: user,
      transcript: transcript,
      locale: locale,
      confirmed: confirmed,
    );

    // Optionally attach synthesized Timbre v3.0 TTS audio when live key is configured.
    if (gnani.isConfigured) {
      final audioB64 = await gnani.synthesizeSpeechBase64(
        text: response.responseText,
        locale: locale,
      );
      if (audioB64 != null) {
        return response.copyWith(
          ttsAudioBase64: audioB64,
          ttsMimeType: 'audio/wav',
        );
      }
    }
    return response;
  }

  /// Transcribes short audio clips (≤ 30s) via Gnani Prisma v3.0 STT.
  Future<String?> transcribeAudio(
    Session session, {
    required String audioBase64,
    String fileName = 'recording.wav',
    String locale = 'indic-auto',
  }) async {
    await AuthGuard.requireProfile(session);
    final gnani = ProviderRegistry.gnani(session);
    if (!gnani.isConfigured) return null;
    final bytes = base64Decode(audioBase64);
    return gnani.transcribeAudio(
      audioBytes: bytes,
      fileName: fileName,
      locale: locale,
    );
  }

  /// Synthesizes text to speech via Gnani Timbre v3.0 TTS.
  Future<String?> synthesizeSpeech(
    Session session, {
    required String text,
    String locale = 'en-IN',
  }) async {
    await AuthGuard.requireProfile(session);
    final gnani = ProviderRegistry.gnani(session);
    return gnani.synthesizeSpeechBase64(text: text, locale: locale);
  }

  Future<List<VoiceInteraction>> recentHistory(Session session) async {
    final user = await AuthGuard.requireProfile(session);
    return VoiceInteraction.db.find(
      session,
      where: (t) => t.userId.equals(user.id!),
      orderBy: (t) => t.createdAt.desc(),
      limit: 15,
    );
  }
}
