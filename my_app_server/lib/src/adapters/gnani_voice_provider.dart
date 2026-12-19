import '../generated/protocol.dart';

/// Structured interpretation returned by a voice AI provider adapter.
class GnaniInterpretation {
  final String providerName;
  final bool isMockProvider;
  final String normalizedTranscript;
  final VoiceIntent intent;
  final String? extractedQuery;
  final bool requiresConfirmation;
  final String? confirmationAction;

  const GnaniInterpretation({
    required this.providerName,
    required this.isMockProvider,
    required this.normalizedTranscript,
    required this.intent,
    this.extractedQuery,
    this.requiresConfirmation = false,
    this.confirmationAction,
  });
}

/// Replaceable Gnani Voice AI adapter interface.
///
/// External voice providers never access PostgreSQL directly or bypass
/// Serverpod authentication. Credentials must come from secure config.
abstract class IGnaniVoiceProvider {
  String get providerName;
  bool get isMockProvider;

  Future<GnaniInterpretation> interpretTranscript({
    required String transcript,
    String locale = 'en-IN',
  });
}

/// Clearly labelled development fallback adapter for Gnani Voice AI.
///
/// Used when live Gnani API credentials/endpoints are not configured.
class MockGnaniVoiceProvider implements IGnaniVoiceProvider {
  const MockGnaniVoiceProvider();

  @override
  String get providerName => 'gnani-dev-fallback';

  @override
  bool get isMockProvider => true;

  @override
  Future<GnaniInterpretation> interpretTranscript({
    required String transcript,
    String locale = 'en-IN',
  }) async {
    final cleaned = transcript.trim();
    final lower = cleaned.toLowerCase();

    if (lower.contains('breakdown') ||
        lower.contains('flat tyre') ||
        lower.contains('emergency') ||
        lower.contains('sos')) {
      return GnaniInterpretation(
        providerName: providerName,
        isMockProvider: true,
        normalizedTranscript: cleaned,
        intent: VoiceIntent.reportBreakdown,
        requiresConfirmation: true,
        confirmationAction: 'report_breakdown',
      );
    }

    if (lower.contains('cancelled') ||
        lower.contains('canceled') ||
        lower.contains('find another') ||
        lower.contains('backup ride') ||
        lower.contains('stranded')) {
      return GnaniInterpretation(
        providerName: providerName,
        isMockProvider: true,
        normalizedTranscript: cleaned,
        intent: VoiceIntent.requestBackup,
      );
    }

    if (lower.contains('recovery') || lower.contains('replacement status')) {
      return GnaniInterpretation(
        providerName: providerName,
        isMockProvider: true,
        normalizedTranscript: cleaned,
        intent: VoiceIntent.checkRecoveryStatus,
      );
    }

    if (lower.contains('group') || lower.contains('rescue network')) {
      return GnaniInterpretation(
        providerName: providerName,
        isMockProvider: true,
        normalizedTranscript: cleaned,
        intent: VoiceIntent.showBackupGroup,
      );
    }

    if (lower.contains('trust') ||
        lower.contains('score') ||
        lower.contains('reliability')) {
      return GnaniInterpretation(
        providerName: providerName,
        isMockProvider: true,
        normalizedTranscript: cleaned,
        intent: VoiceIntent.checkTrustScore,
      );
    }

    if (lower.contains('carbon') ||
        lower.contains('co2') ||
        lower.contains('emission') ||
        lower.contains('sdg')) {
      return GnaniInterpretation(
        providerName: providerName,
        isMockProvider: true,
        normalizedTranscript: cleaned,
        intent: VoiceIntent.checkCarbonImpact,
      );
    }

    if (lower.contains('eta') ||
        lower.contains('on the way') ||
        lower.contains('delay') ||
        lower.contains('where is my driver')) {
      return GnaniInterpretation(
        providerName: providerName,
        isMockProvider: true,
        normalizedTranscript: cleaned,
        intent: VoiceIntent.checkDriverEta,
      );
    }

    if (lower.contains('cancel my ride') || lower.contains('cancel ride')) {
      return GnaniInterpretation(
        providerName: providerName,
        isMockProvider: true,
        normalizedTranscript: cleaned,
        intent: VoiceIntent.cancelRide,
        requiresConfirmation: true,
        confirmationAction: 'cancel_ride',
      );
    }

    if (lower.contains('notification') || lower.contains('alerts')) {
      return GnaniInterpretation(
        providerName: providerName,
        isMockProvider: true,
        normalizedTranscript: cleaned,
        intent: VoiceIntent.listNotifications,
      );
    }

    if (lower.contains('upcoming') || lower.contains('my rides')) {
      return GnaniInterpretation(
        providerName: providerName,
        isMockProvider: true,
        normalizedTranscript: cleaned,
        intent: VoiceIntent.checkUpcoming,
      );
    }

    if (lower.contains('find') && lower.contains('ride') ||
        lower.contains('college') ||
        lower.contains('office')) {
      return GnaniInterpretation(
        providerName: providerName,
        isMockProvider: true,
        normalizedTranscript: cleaned,
        intent: VoiceIntent.findRide,
        extractedQuery: lower.contains('college')
            ? 'college'
            : lower.contains('office')
            ? 'office'
            : null,
      );
    }

    return GnaniInterpretation(
      providerName: providerName,
      isMockProvider: true,
      normalizedTranscript: cleaned,
      intent: VoiceIntent.unknown,
    );
  }
}
