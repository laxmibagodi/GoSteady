import 'dart:math' as math;

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// SDG 11 (Targets 11.2 & 11.6) sustainable mobility analytics service.
///
/// Always labels VKT and CO2 figures explicitly as transparent estimates based
/// on documented counterfactual assumptions, accounting for driver detours.
class SdgAnalyticsService {
  const SdgAnalyticsService();

  /// Average passenger car emission factor (kg CO2 per vehicle-km, DEFRA-style
  /// baseline estimate).
  static const double defaultEmissionFactorKgPerKm = 0.171;

  /// Counterfactual factor: share of passengers who would otherwise drive solo
  /// (conservative 0.72 factor accounting for transit/two-wheeler mix).
  static const double soloCarDisplacementFactor = 0.72;

  static const String assumptionNote =
      'Estimate based on 0.171 kg CO2/km average car emission factor and 72% solo-vehicle displacement assumption, minus recorded driver detours.';

  /// Persists an [ImpactRecord] when a shared ride completes.
  Future<ImpactRecord> recordCompletedRideImpact(
    Session session, {
    required Ride ride,
    required List<RideParticipant> completedParticipants,
  }) async {
    final passengers = completedParticipants.length;
    final detourKm = completedParticipants.fold<double>(
      0.0,
      (sum, p) => sum + p.detourKm,
    );
    final rawVktAvoided =
        passengers * ride.distanceKm * soloCarDisplacementFactor;
    final netVktAvoided = math.max(0.0, rawVktAvoided - detourKm);
    final co2Avoided = netVktAvoided * defaultEmissionFactorKgPerKm;

    return ImpactRecord.db.insertRow(
      session,
      ImpactRecord(
        rideId: ride.id,
        userId: ride.driverId,
        passengersTransported: passengers,
        sharedDistanceKm: _round2(ride.distanceKm),
        driverDetourKm: _round2(detourKm),
        estimatedVktAvoidedKm: _round2(rawVktAvoided),
        estimatedNetVktAvoidedKm: _round2(netVktAvoided),
        estimatedCo2AvoidedKg: _round2(co2Avoided),
        emissionFactorKgPerKm: defaultEmissionFactorKgPerKm,
        assumptionNote: assumptionNote,
        isEstimate: true,
        recordedAt: DateTime.now().toUtc(),
      ),
    );
  }

  /// Aggregates live SDG 11 metrics from PostgreSQL records.
  Future<SdgImpactSummary> getSummary(Session session) async {
    final records = await ImpactRecord.db.find(session);
    final recoveries = await RecoveryRequest.db.find(session);
    final users = await UserProfile.db.count(session);

    int totalPassengers = 0;
    double rawVkt = 0;
    double totalDetour = 0;
    double netVkt = 0;
    double co2 = 0;

    for (final r in records) {
      totalPassengers += r.passengersTransported;
      rawVkt += r.estimatedVktAvoidedKm;
      totalDetour += r.driverDetourKm;
      netVkt += r.estimatedNetVktAvoidedKm;
      co2 += r.estimatedCo2AvoidedKg;
    }

    final successfulRecoveries = recoveries
        .where(
          (r) =>
              r.status == RecoveryStatus.recovered ||
              r.status == RecoveryStatus.partiallyRecovered,
        )
        .length;
    final successRate = recoveries.isEmpty
        ? 100.0
        : (successfulRecoveries / recoveries.length) * 100.0;

    return SdgImpactSummary(
      totalSharedRides: records.length,
      totalPassengersTransported: totalPassengers,
      estimatedVktAvoidedKm: _round2(rawVkt),
      totalDetourKm: _round2(totalDetour),
      estimatedNetVktAvoidedKm: _round2(netVkt),
      estimatedCo2AvoidedKg: _round2(co2),
      recoverySuccessRatePct: _round1(successRate),
      participatingUsers: users,
      assumptionNote: assumptionNote,
      isEstimate: true,
    );
  }

  /// Computes estimated CO2 avoided attributable to a specific user.
  Future<double> getUserCarbonAvoidedKg(Session session, int userId) async {
    final driverRides = await Ride.db.find(
      session,
      where: (t) => t.driverId.equals(userId),
    );
    final passengerParticipations = await RideParticipant.db.find(
      session,
      where: (t) =>
          t.passengerId.equals(userId) &
          t.status.equals(ParticipantStatus.completed),
    );

    final relevantRideIds = <int>{
      ...driverRides.map((r) => r.id!).toSet(),
      ...passengerParticipations.map((p) => p.rideId).toSet(),
    };
    if (relevantRideIds.isEmpty) return 0.0;

    final records = await ImpactRecord.db.find(
      session,
      where: (t) => t.rideId.inSet(relevantRideIds),
    );
    double total = 0;
    for (final rec in records) {
      if (rec.userId == userId) {
        total += rec.estimatedCo2AvoidedKg;
      } else if (rec.passengersTransported > 0) {
        total += rec.estimatedCo2AvoidedKg / rec.passengersTransported;
      }
    }
    return _round2(total);
  }

  static double _round1(double v) => (v * 10).roundToDouble() / 10;
  static double _round2(double v) => (v * 100).roundToDouble() / 100;
}
