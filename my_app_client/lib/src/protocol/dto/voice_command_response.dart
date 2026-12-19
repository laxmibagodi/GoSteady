/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../enums/voice_intent.dart' as _ip2p184j;

abstract class VoiceCommandResponse
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  VoiceCommandResponse._({
    required this.providerName,
    required this.isMockProvider,
    required this.transcript,
    required this.intent,
    required this.responseText,
    required this.requiresConfirmation,
    this.confirmationAction,
    this.payloadJson,
    this.ttsAudioBase64,
    this.ttsMimeType,
    required this.timestamp,
  });

  factory VoiceCommandResponse({
    required String providerName,
    required bool isMockProvider,
    required String transcript,
    required _ip2p184j.VoiceIntent intent,
    required String responseText,
    required bool requiresConfirmation,
    String? confirmationAction,
    String? payloadJson,
    String? ttsAudioBase64,
    String? ttsMimeType,
    required DateTime timestamp,
  }) = _VoiceCommandResponseImpl;

  factory VoiceCommandResponse.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return VoiceCommandResponse(
      providerName: jsonSerialization['providerName'] as String,
      isMockProvider: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isMockProvider'],
      ),
      transcript: jsonSerialization['transcript'] as String,
      intent: _ip2p184j.VoiceIntent.fromJson(
        (jsonSerialization['intent'] as String),
      ),
      responseText: jsonSerialization['responseText'] as String,
      requiresConfirmation: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['requiresConfirmation'],
      ),
      confirmationAction: jsonSerialization['confirmationAction'] as String?,
      payloadJson: jsonSerialization['payloadJson'] as String?,
      ttsAudioBase64: jsonSerialization['ttsAudioBase64'] as String?,
      ttsMimeType: jsonSerialization['ttsMimeType'] as String?,
      timestamp: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['timestamp'],
      ),
    );
  }

  String providerName;

  bool isMockProvider;

  String transcript;

  _ip2p184j.VoiceIntent intent;

  String responseText;

  bool requiresConfirmation;

  String? confirmationAction;

  String? payloadJson;

  String? ttsAudioBase64;

  String? ttsMimeType;

  DateTime timestamp;

  /// Returns a shallow copy of this [VoiceCommandResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  VoiceCommandResponse copyWith({
    String? providerName,
    bool? isMockProvider,
    String? transcript,
    _ip2p184j.VoiceIntent? intent,
    String? responseText,
    bool? requiresConfirmation,
    String? confirmationAction,
    String? payloadJson,
    String? ttsAudioBase64,
    String? ttsMimeType,
    DateTime? timestamp,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'VoiceCommandResponse',
      'providerName': providerName,
      'isMockProvider': isMockProvider,
      'transcript': transcript,
      'intent': intent.toJson(),
      'responseText': responseText,
      'requiresConfirmation': requiresConfirmation,
      if (confirmationAction != null) 'confirmationAction': confirmationAction,
      if (payloadJson != null) 'payloadJson': payloadJson,
      if (ttsAudioBase64 != null) 'ttsAudioBase64': ttsAudioBase64,
      if (ttsMimeType != null) 'ttsMimeType': ttsMimeType,
      'timestamp': timestamp.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'VoiceCommandResponse',
      'providerName': providerName,
      'isMockProvider': isMockProvider,
      'transcript': transcript,
      'intent': intent.toJson(),
      'responseText': responseText,
      'requiresConfirmation': requiresConfirmation,
      if (confirmationAction != null) 'confirmationAction': confirmationAction,
      if (payloadJson != null) 'payloadJson': payloadJson,
      if (ttsAudioBase64 != null) 'ttsAudioBase64': ttsAudioBase64,
      if (ttsMimeType != null) 'ttsMimeType': ttsMimeType,
      'timestamp': timestamp.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _VoiceCommandResponseImpl extends VoiceCommandResponse {
  _VoiceCommandResponseImpl({
    required String providerName,
    required bool isMockProvider,
    required String transcript,
    required _ip2p184j.VoiceIntent intent,
    required String responseText,
    required bool requiresConfirmation,
    String? confirmationAction,
    String? payloadJson,
    String? ttsAudioBase64,
    String? ttsMimeType,
    required DateTime timestamp,
  }) : super._(
         providerName: providerName,
         isMockProvider: isMockProvider,
         transcript: transcript,
         intent: intent,
         responseText: responseText,
         requiresConfirmation: requiresConfirmation,
         confirmationAction: confirmationAction,
         payloadJson: payloadJson,
         ttsAudioBase64: ttsAudioBase64,
         ttsMimeType: ttsMimeType,
         timestamp: timestamp,
       );

  /// Returns a shallow copy of this [VoiceCommandResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  VoiceCommandResponse copyWith({
    String? providerName,
    bool? isMockProvider,
    String? transcript,
    _ip2p184j.VoiceIntent? intent,
    String? responseText,
    bool? requiresConfirmation,
    Object? confirmationAction = _Undefined,
    Object? payloadJson = _Undefined,
    Object? ttsAudioBase64 = _Undefined,
    Object? ttsMimeType = _Undefined,
    DateTime? timestamp,
  }) {
    return VoiceCommandResponse(
      providerName: providerName ?? this.providerName,
      isMockProvider: isMockProvider ?? this.isMockProvider,
      transcript: transcript ?? this.transcript,
      intent: intent ?? this.intent,
      responseText: responseText ?? this.responseText,
      requiresConfirmation: requiresConfirmation ?? this.requiresConfirmation,
      confirmationAction: confirmationAction is String?
          ? confirmationAction
          : this.confirmationAction,
      payloadJson: payloadJson is String? ? payloadJson : this.payloadJson,
      ttsAudioBase64: ttsAudioBase64 is String?
          ? ttsAudioBase64
          : this.ttsAudioBase64,
      ttsMimeType: ttsMimeType is String? ? ttsMimeType : this.ttsMimeType,
      timestamp: timestamp ?? this.timestamp,
    );
  }
}
