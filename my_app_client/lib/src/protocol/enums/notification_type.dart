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

enum NotificationType implements _isc.SerializableModel {
  rideConfirmed,
  rideCancelled,
  backupRecommendation,
  passengerAccepted,
  replacementConfirmed,
  etaUpdate,
  delayAlert,
  checkInReminder,
  emergencyAlert,
  disputeUpdate,
  trustScoreChange,
  systemInfo;

  static NotificationType fromJson(String name) {
    switch (name) {
      case 'rideConfirmed':
        return NotificationType.rideConfirmed;
      case 'rideCancelled':
        return NotificationType.rideCancelled;
      case 'backupRecommendation':
        return NotificationType.backupRecommendation;
      case 'passengerAccepted':
        return NotificationType.passengerAccepted;
      case 'replacementConfirmed':
        return NotificationType.replacementConfirmed;
      case 'etaUpdate':
        return NotificationType.etaUpdate;
      case 'delayAlert':
        return NotificationType.delayAlert;
      case 'checkInReminder':
        return NotificationType.checkInReminder;
      case 'emergencyAlert':
        return NotificationType.emergencyAlert;
      case 'disputeUpdate':
        return NotificationType.disputeUpdate;
      case 'trustScoreChange':
        return NotificationType.trustScoreChange;
      case 'systemInfo':
        return NotificationType.systemInfo;
      default:
        throw ArgumentError(
          'Value "$name" cannot be converted to "NotificationType"',
        );
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
