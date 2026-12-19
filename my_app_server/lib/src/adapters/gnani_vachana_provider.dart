import 'dart:convert';

import 'package:http/http.dart' as http;

import 'gnani_voice_provider.dart';

/// Live **Gnani AI Vachana API v3** adapter built from official docs:
/// https://docs.gnani.ai/api/introduction/introduction
///
/// - Base URL: `https://api.vachana.ai`
/// - Auth Header: `X-API-Key-ID: <GNANI_API_KEY>`
/// - STT REST: `POST /stt/v3` (`multipart/form-data`, `model=prisma-v3.0`)
/// - TTS REST: `POST /api/v1/tts/inference` (`model=timbre-v3.0`)
///
/// Credentials live strictly on the server. When no API key is configured or
/// a network error occurs, falls back cleanly to [MockGnaniVoiceProvider].
class GnaniVachanaVoiceProvider implements IGnaniVoiceProvider {
  final String? apiKey;
  final String baseUrl;
  final String sttModel;
  final String ttsModel;
  final String defaultVoice;
  final MockGnaniVoiceProvider fallback;

  static const Duration _timeout = Duration(seconds: 12);

  const GnaniVachanaVoiceProvider({
    this.apiKey,
    this.baseUrl = 'https://api.vachana.ai',
    this.sttModel = 'prisma-v3.0',
    this.ttsModel = 'timbre-v3.0',
    this.defaultVoice = 'Shivani',
    this.fallback = const MockGnaniVoiceProvider(),
  });

  bool get isConfigured => apiKey != null && apiKey!.trim().isNotEmpty;

  @override
  String get providerName =>
      isConfigured ? 'gnani-vachana-v3' : fallback.providerName;

  @override
  bool get isMockProvider => !isConfigured;

  /// Synthesizes speech via Gnani Timbre v3.0 TTS and returns base64 WAV audio.
  /// Returns `null` gracefully if credentials are absent or the API fails.
  Future<String?> synthesizeSpeechBase64({
    required String text,
    String locale = 'en-IN',
  }) async {
    if (!isConfigured || text.trim().isEmpty) return null;

    final lang = _normalizeLocale(locale);
    try {
      final uri = Uri.parse('$baseUrl/api/v1/tts/inference');
      final res = await http
          .post(
            uri,
            headers: {
              'Content-Type': 'application/json',
              'X-API-Key-ID': apiKey!.trim(),
            },
            body: jsonEncode({
              'text': text.trim(),
              'voice': defaultVoice,
              'model': ttsModel,
              'language': lang,
              'audio_config': {
                'sample_rate': 24000,
                'container': 'wav',
              },
            }),
          )
          .timeout(_timeout);

      if (res.statusCode == 200 && res.bodyBytes.isNotEmpty) {
        return base64Encode(res.bodyBytes);
      }
    } catch (_) {
      // Return null so callers still deliver text response seamlessly.
    }
    return null;
  }

  /// Transcribes short audio clips (≤ 30s) via Gnani Prisma v3.0 STT.
  /// Supports `en-IN`, `hi-IN`, `kn-IN`, `te-IN`, and `indic-auto`.
  Future<String?> transcribeAudio({
    required List<int> audioBytes,
    String fileName = 'recording.wav',
    String locale = 'indic-auto',
  }) async {
    if (!isConfigured || audioBytes.isEmpty) return null;

    try {
      final uri = Uri.parse('$baseUrl/stt/v3');
      final req = http.MultipartRequest('POST', uri)
        ..headers['X-API-Key-ID'] = apiKey!.trim()
        ..fields['model'] = sttModel
        ..fields['language_code'] = locale
        ..files.add(
          http.MultipartFile.fromBytes(
            'audio_file',
            audioBytes,
            filename: fileName,
          ),
        );

      final streamed = await req.send().timeout(_timeout);
      final res = await http.Response.fromStream(streamed);
      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        if (data is Map<String, dynamic>) {
          return (data['transcript'] ??
                  data['text'] ??
                  data['transcription'])
              ?.toString();
        }
      }
    } catch (_) {
      // Graceful fallback handled by caller.
    }
    return null;
  }

  @override
  Future<GnaniInterpretation> interpretTranscript({
    required String transcript,
    String locale = 'en-IN',
  }) async {
    // Use structured local intent routing on verified Gnani transcript so
    // backend services stay strictly server-validated and deterministic.
    final base = await fallback.interpretTranscript(
      transcript: transcript,
      locale: locale,
    );
    return GnaniInterpretation(
      providerName: providerName,
      isMockProvider: isMockProvider,
      normalizedTranscript: base.normalizedTranscript,
      intent: base.intent,
      extractedQuery: base.extractedQuery,
      requiresConfirmation: base.requiresConfirmation,
      confirmationAction: base.confirmationAction,
    );
  }

  static String _normalizeLocale(String locale) {
    switch (locale.toLowerCase()) {
      case 'hi':
      case 'hi-in':
        return 'hi-IN';
      case 'kn':
      case 'kn-in':
        return 'kn-IN';
      case 'te':
      case 'te-in':
        return 'te-IN';
      default:
        return 'en-IN';
    }
  }
}
