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

abstract class VoiceInteraction
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  VoiceInteraction._({
    this.id,
    required this.userId,
    required this.providerName,
    bool? isMockProvider,
    required this.transcript,
    required this.detectedIntent,
    required this.responseText,
    bool? requiresConfirmation,
    bool? wasConfirmed,
    DateTime? createdAt,
  }) : isMockProvider = isMockProvider ?? true,
       requiresConfirmation = requiresConfirmation ?? false,
       wasConfirmed = wasConfirmed ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory VoiceInteraction({
    int? id,
    required int userId,
    required String providerName,
    bool? isMockProvider,
    required String transcript,
    required _ip2p184j.VoiceIntent detectedIntent,
    required String responseText,
    bool? requiresConfirmation,
    bool? wasConfirmed,
    DateTime? createdAt,
  }) = _VoiceInteractionImpl;

  factory VoiceInteraction.fromJson(Map<String, dynamic> jsonSerialization) {
    return VoiceInteraction(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      providerName: jsonSerialization['providerName'] as String,
      isMockProvider: jsonSerialization['isMockProvider'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['isMockProvider'],
            ),
      transcript: jsonSerialization['transcript'] as String,
      detectedIntent: _ip2p184j.VoiceIntent.fromJson(
        (jsonSerialization['detectedIntent'] as String),
      ),
      responseText: jsonSerialization['responseText'] as String,
      requiresConfirmation: jsonSerialization['requiresConfirmation'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['requiresConfirmation'],
            ),
      wasConfirmed: jsonSerialization['wasConfirmed'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['wasConfirmed']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int userId;

  String providerName;

  bool isMockProvider;

  String transcript;

  _ip2p184j.VoiceIntent detectedIntent;

  String responseText;

  bool requiresConfirmation;

  bool wasConfirmed;

  DateTime createdAt;

  /// Returns a shallow copy of this [VoiceInteraction]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  VoiceInteraction copyWith({
    int? id,
    int? userId,
    String? providerName,
    bool? isMockProvider,
    String? transcript,
    _ip2p184j.VoiceIntent? detectedIntent,
    String? responseText,
    bool? requiresConfirmation,
    bool? wasConfirmed,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'VoiceInteraction',
      if (id != null) 'id': id,
      'userId': userId,
      'providerName': providerName,
      'isMockProvider': isMockProvider,
      'transcript': transcript,
      'detectedIntent': detectedIntent.toJson(),
      'responseText': responseText,
      'requiresConfirmation': requiresConfirmation,
      'wasConfirmed': wasConfirmed,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'VoiceInteraction',
      if (id != null) 'id': id,
      'userId': userId,
      'providerName': providerName,
      'isMockProvider': isMockProvider,
      'transcript': transcript,
      'detectedIntent': detectedIntent.toJson(),
      'responseText': responseText,
      'requiresConfirmation': requiresConfirmation,
      'wasConfirmed': wasConfirmed,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _VoiceInteractionImpl extends VoiceInteraction {
  _VoiceInteractionImpl({
    int? id,
    required int userId,
    required String providerName,
    bool? isMockProvider,
    required String transcript,
    required _ip2p184j.VoiceIntent detectedIntent,
    required String responseText,
    bool? requiresConfirmation,
    bool? wasConfirmed,
    DateTime? createdAt,
  }) : super._(
         id: id,
         userId: userId,
         providerName: providerName,
         isMockProvider: isMockProvider,
         transcript: transcript,
         detectedIntent: detectedIntent,
         responseText: responseText,
         requiresConfirmation: requiresConfirmation,
         wasConfirmed: wasConfirmed,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [VoiceInteraction]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  VoiceInteraction copyWith({
    Object? id = _Undefined,
    int? userId,
    String? providerName,
    bool? isMockProvider,
    String? transcript,
    _ip2p184j.VoiceIntent? detectedIntent,
    String? responseText,
    bool? requiresConfirmation,
    bool? wasConfirmed,
    DateTime? createdAt,
  }) {
    return VoiceInteraction(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      providerName: providerName ?? this.providerName,
      isMockProvider: isMockProvider ?? this.isMockProvider,
      transcript: transcript ?? this.transcript,
      detectedIntent: detectedIntent ?? this.detectedIntent,
      responseText: responseText ?? this.responseText,
      requiresConfirmation: requiresConfirmation ?? this.requiresConfirmation,
      wasConfirmed: wasConfirmed ?? this.wasConfirmed,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
