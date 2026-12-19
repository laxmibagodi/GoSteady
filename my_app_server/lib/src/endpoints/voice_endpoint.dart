import 'package:serverpod/serverpod.dart';

import '../auth/auth_guard.dart';
import '../generated/protocol.dart';
import '../services/voice_assistant_service.dart';

/// Authenticated Voice Assistant endpoint backed by the replaceable Gnani AI
/// provider adapter (`gnani-dev-fallback` when live credentials are absent).
class VoiceEndpoint extends Endpoint {
  final VoiceAssistantService _service = const VoiceAssistantService();

  @override
  bool get requireLogin => true;

  Future<VoiceCommandResponse> sendCommand(
    Session session, {
    required String transcript,
    String locale = 'en-IN',
    bool confirmed = false,
  }) async {
    final user = await AuthGuard.requireProfile(session);
    return _service.processCommand(
      session,
      user: user,
      transcript: transcript,
      locale: locale,
      confirmed: confirmed,
    );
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
