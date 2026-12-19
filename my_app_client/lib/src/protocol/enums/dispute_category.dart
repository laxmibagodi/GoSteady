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

enum DisputeCategory implements _isc.SerializableModel {
  noShow,
  lateCancellation,
  unsafeDriving,
  routeDeviation,
  fareOrCost,
  emergencyVerification,
  other;

  static DisputeCategory fromJson(String name) {
    switch (name) {
      case 'noShow':
        return DisputeCategory.noShow;
      case 'lateCancellation':
        return DisputeCategory.lateCancellation;
      case 'unsafeDriving':
        return DisputeCategory.unsafeDriving;
      case 'routeDeviation':
        return DisputeCategory.routeDeviation;
      case 'fareOrCost':
        return DisputeCategory.fareOrCost;
      case 'emergencyVerification':
        return DisputeCategory.emergencyVerification;
      case 'other':
        return DisputeCategory.other;
      default:
        throw ArgumentError(
          'Value "$name" cannot be converted to "DisputeCategory"',
        );
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
