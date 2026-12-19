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

enum VoiceIntent implements _isc.SerializableModel {
  findRide,
  checkUpcoming,
  checkDriverEta,
  cancelRide,
  requestBackup,
  checkRecoveryStatus,
  showBackupGroup,
  reportBreakdown,
  checkTrustScore,
  checkCarbonImpact,
  listNotifications,
  unknown;

  static VoiceIntent fromJson(String name) {
    switch (name) {
      case 'findRide':
        return VoiceIntent.findRide;
      case 'checkUpcoming':
        return VoiceIntent.checkUpcoming;
      case 'checkDriverEta':
        return VoiceIntent.checkDriverEta;
      case 'cancelRide':
        return VoiceIntent.cancelRide;
      case 'requestBackup':
        return VoiceIntent.requestBackup;
      case 'checkRecoveryStatus':
        return VoiceIntent.checkRecoveryStatus;
      case 'showBackupGroup':
        return VoiceIntent.showBackupGroup;
      case 'reportBreakdown':
        return VoiceIntent.reportBreakdown;
      case 'checkTrustScore':
        return VoiceIntent.checkTrustScore;
      case 'checkCarbonImpact':
        return VoiceIntent.checkCarbonImpact;
      case 'listNotifications':
        return VoiceIntent.listNotifications;
      case 'unknown':
        return VoiceIntent.unknown;
      default:
        throw ArgumentError(
          'Value "$name" cannot be converted to "VoiceIntent"',
        );
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
