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
import '../enums/notification_type.dart' as _izfnm04l;

abstract class AppNotification
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AppNotification._({
    this.id,
    required this.userId,
    this.rideId,
    this.recoveryRequestId,
    required this.type,
    required this.title,
    required this.body,
    this.dedupeKey,
    bool? isRead,
    String? deliveryStatus,
    DateTime? createdAt,
  }) : isRead = isRead ?? false,
       deliveryStatus = deliveryStatus ?? 'delivered',
       createdAt = createdAt ?? DateTime.now();

  factory AppNotification({
    int? id,
    required int userId,
    int? rideId,
    int? recoveryRequestId,
    required _izfnm04l.NotificationType type,
    required String title,
    required String body,
    String? dedupeKey,
    bool? isRead,
    String? deliveryStatus,
    DateTime? createdAt,
  }) = _AppNotificationImpl;

  factory AppNotification.fromJson(Map<String, dynamic> jsonSerialization) {
    return AppNotification(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      rideId: jsonSerialization['rideId'] as int?,
      recoveryRequestId: jsonSerialization['recoveryRequestId'] as int?,
      type: _izfnm04l.NotificationType.fromJson(
        (jsonSerialization['type'] as String),
      ),
      title: jsonSerialization['title'] as String,
      body: jsonSerialization['body'] as String,
      dedupeKey: jsonSerialization['dedupeKey'] as String?,
      isRead: jsonSerialization['isRead'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isRead']),
      deliveryStatus: jsonSerialization['deliveryStatus'] as String?,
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

  int? rideId;

  int? recoveryRequestId;

  _izfnm04l.NotificationType type;

  String title;

  String body;

  String? dedupeKey;

  bool isRead;

  String deliveryStatus;

  DateTime createdAt;

  /// Returns a shallow copy of this [AppNotification]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AppNotification copyWith({
    int? id,
    int? userId,
    int? rideId,
    int? recoveryRequestId,
    _izfnm04l.NotificationType? type,
    String? title,
    String? body,
    String? dedupeKey,
    bool? isRead,
    String? deliveryStatus,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AppNotification',
      if (id != null) 'id': id,
      'userId': userId,
      if (rideId != null) 'rideId': rideId,
      if (recoveryRequestId != null) 'recoveryRequestId': recoveryRequestId,
      'type': type.toJson(),
      'title': title,
      'body': body,
      if (dedupeKey != null) 'dedupeKey': dedupeKey,
      'isRead': isRead,
      'deliveryStatus': deliveryStatus,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AppNotification',
      if (id != null) 'id': id,
      'userId': userId,
      if (rideId != null) 'rideId': rideId,
      if (recoveryRequestId != null) 'recoveryRequestId': recoveryRequestId,
      'type': type.toJson(),
      'title': title,
      'body': body,
      if (dedupeKey != null) 'dedupeKey': dedupeKey,
      'isRead': isRead,
      'deliveryStatus': deliveryStatus,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AppNotificationImpl extends AppNotification {
  _AppNotificationImpl({
    int? id,
    required int userId,
    int? rideId,
    int? recoveryRequestId,
    required _izfnm04l.NotificationType type,
    required String title,
    required String body,
    String? dedupeKey,
    bool? isRead,
    String? deliveryStatus,
    DateTime? createdAt,
  }) : super._(
         id: id,
         userId: userId,
         rideId: rideId,
         recoveryRequestId: recoveryRequestId,
         type: type,
         title: title,
         body: body,
         dedupeKey: dedupeKey,
         isRead: isRead,
         deliveryStatus: deliveryStatus,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [AppNotification]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AppNotification copyWith({
    Object? id = _Undefined,
    int? userId,
    Object? rideId = _Undefined,
    Object? recoveryRequestId = _Undefined,
    _izfnm04l.NotificationType? type,
    String? title,
    String? body,
    Object? dedupeKey = _Undefined,
    bool? isRead,
    String? deliveryStatus,
    DateTime? createdAt,
  }) {
    return AppNotification(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      rideId: rideId is int? ? rideId : this.rideId,
      recoveryRequestId: recoveryRequestId is int?
          ? recoveryRequestId
          : this.recoveryRequestId,
      type: type ?? this.type,
      title: title ?? this.title,
      body: body ?? this.body,
      dedupeKey: dedupeKey is String? ? dedupeKey : this.dedupeKey,
      isRead: isRead ?? this.isRead,
      deliveryStatus: deliveryStatus ?? this.deliveryStatus,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
