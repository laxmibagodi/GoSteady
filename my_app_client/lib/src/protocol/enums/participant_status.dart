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

enum ParticipantStatus implements _isc.SerializableModel {
  requested,
  confirmed,
  checkedIn,
  completed,
  cancelled,
  noShow,
  disrupted,
  recovered;

  static ParticipantStatus fromJson(String name) {
    switch (name) {
      case 'requested':
        return ParticipantStatus.requested;
      case 'confirmed':
        return ParticipantStatus.confirmed;
      case 'checkedIn':
        return ParticipantStatus.checkedIn;
      case 'completed':
        return ParticipantStatus.completed;
      case 'cancelled':
        return ParticipantStatus.cancelled;
      case 'noShow':
        return ParticipantStatus.noShow;
      case 'disrupted':
        return ParticipantStatus.disrupted;
      case 'recovered':
        return ParticipantStatus.recovered;
      default:
        throw ArgumentError(
          'Value "$name" cannot be converted to "ParticipantStatus"',
        );
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
