import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// M3 — Dynamic Commute Rescue Network Service.
///
/// Manages recurring primary/backup college and office commute groups and
/// supplies corridor fallback seats when individual replacement rides cannot
/// absorb all disrupted passengers.
class RescueNetworkService {
  const RescueNetworkService();

  Future<List<CommuteBackupGroup>> listGroups(
    Session session, {
    String? corridorCode,
    CommuterType? commuterType,
  }) async {
    return CommuteBackupGroup.db.find(
      session,
      where: (t) {
        var expr = t.isActive.equals(true);
        if (corridorCode != null && corridorCode.trim().isNotEmpty) {
          expr = expr & t.corridorCode.equals(corridorCode.trim());
        }
        if (commuterType != null) {
          expr = expr & t.commuterType.equals(commuterType);
        }
        return expr;
      },
      orderBy: (t) => t.isPrimary.desc(),
    );
  }

  Future<CommuteBackupGroup> createGroup(
    Session session, {
    required UserProfile creator,
    required String name,
    required String corridorCode,
    required CommuterType commuterType,
    required String originLabel,
    required String destinationLabel,
    required String departureWindow,
    bool isPrimary = false,
    int maxMembers = 12,
    bool hasBackupVehicle = false,
    int backupSeatCapacity = 0,
  }) async {
    final group = await CommuteBackupGroup.db.insertRow(
      session,
      CommuteBackupGroup(
        name: name.trim(),
        corridorCode: corridorCode.trim(),
        commuterType: commuterType,
        originLabel: originLabel.trim(),
        destinationLabel: destinationLabel.trim(),
        departureWindow: departureWindow.trim(),
        isPrimary: isPrimary,
        maxMembers: maxMembers.clamp(2, 50),
        activeSeatsAvailable: hasBackupVehicle ? backupSeatCapacity : 0,
        createdByUserId: creator.id,
        isActive: true,
        createdAt: DateTime.now().toUtc(),
      ),
    );

    await CommuteBackupGroupMember.db.insertRow(
      session,
      CommuteBackupGroupMember(
        groupId: group.id!,
        userId: creator.id!,
        memberRole: 'leader',
        hasBackupVehicle: hasBackupVehicle,
        backupSeatCapacity: hasBackupVehicle ? backupSeatCapacity : 0,
        joinedAt: DateTime.now().toUtc(),
      ),
    );

    return group;
  }

  Future<BackupGroupDetail> getGroupDetail(
    Session session,
    int groupId,
  ) async {
    final group = await CommuteBackupGroup.db.findById(session, groupId);
    if (group == null) {
      throw RideSureException(
        code: 'GROUP_NOT_FOUND',
        message: 'Commute backup group not found.',
      );
    }

    final members = await CommuteBackupGroupMember.db.find(
      session,
      where: (t) => t.groupId.equals(groupId),
      orderBy: (t) => t.joinedAt.asc(),
    );

    final memberIds = members.map((m) => m.userId).toSet();
    final profiles = memberIds.isEmpty
        ? <UserProfile>[]
        : await UserProfile.db.find(
            session,
            where: (t) => t.id.inSet(memberIds),
          );
    final memberNames = <int, String>{
      for (final p in profiles) p.id!: p.fullName,
    };

    final compatibleRides = await Ride.db.find(
      session,
      where: (t) =>
          t.corridorCode.equals(group.corridorCode) &
          t.availableSeats.notEquals(0) &
          (t.status.equals(RideStatus.scheduled) |
              t.status.equals(RideStatus.confirmed)),
      orderBy: (t) => t.departureTime.asc(),
      limit: 10,
    );

    return BackupGroupDetail(
      group: group,
      members: members,
      memberNames: memberNames,
      compatibleRides: compatibleRides,
    );
  }

  Future<CommuteBackupGroup> joinGroup(
    Session session, {
    required UserProfile user,
    required int groupId,
    bool hasBackupVehicle = false,
    int backupSeatCapacity = 0,
  }) async {
    final group = await CommuteBackupGroup.db.findById(session, groupId);
    if (group == null || !group.isActive) {
      throw RideSureException(
        code: 'GROUP_NOT_FOUND',
        message: 'Commute backup group is not available.',
      );
    }

    final existing = await CommuteBackupGroupMember.db.findFirstRow(
      session,
      where: (t) => t.groupId.equals(groupId) & t.userId.equals(user.id!),
    );
    if (existing != null) {
      return group;
    }

    final count = await CommuteBackupGroupMember.db.count(
      session,
      where: (t) => t.groupId.equals(groupId),
    );
    if (count >= group.maxMembers) {
      throw RideSureException(
        code: 'GROUP_FULL',
        message: 'This commute backup group has reached capacity.',
      );
    }

    final seatsToAdd = hasBackupVehicle ? backupSeatCapacity.clamp(0, 6) : 0;
    await CommuteBackupGroupMember.db.insertRow(
      session,
      CommuteBackupGroupMember(
        groupId: groupId,
        userId: user.id!,
        memberRole: hasBackupVehicle ? 'driver' : 'member',
        hasBackupVehicle: hasBackupVehicle,
        backupSeatCapacity: seatsToAdd,
        joinedAt: DateTime.now().toUtc(),
      ),
    );

    return CommuteBackupGroup.db.updateRow(
      session,
      group.copyWith(
        activeSeatsAvailable: group.activeSeatsAvailable + seatsToAdd,
      ),
    );
  }

  Future<void> leaveGroup(
    Session session, {
    required UserProfile user,
    required int groupId,
  }) async {
    final member = await CommuteBackupGroupMember.db.findFirstRow(
      session,
      where: (t) => t.groupId.equals(groupId) & t.userId.equals(user.id!),
    );
    if (member == null) return;

    await CommuteBackupGroupMember.db.deleteRow(session, member);
    final group = await CommuteBackupGroup.db.findById(session, groupId);
    if (group != null && member.backupSeatCapacity > 0) {
      final remaining = (group.activeSeatsAvailable - member.backupSeatCapacity)
          .clamp(0, 999);
      await CommuteBackupGroup.db.updateRow(
        session,
        group.copyWith(activeSeatsAvailable: remaining),
      );
    }
  }

  /// Finds the strongest backup group for a disrupted corridor.
  Future<CommuteBackupGroup?> findFallbackGroupForCorridor(
    Session session, {
    required String corridorCode,
    required int requiredSeats,
  }) async {
    final groups = await CommuteBackupGroup.db.find(
      session,
      where: (t) =>
          t.corridorCode.equals(corridorCode) & t.isActive.equals(true),
      orderBy: (t) => t.activeSeatsAvailable.desc(),
    );
    if (groups.isEmpty) return null;

    final backupFirst = groups.where((g) => !g.isPrimary).toList();
    final withCapacity = [
      ...backupFirst,
      ...groups.where((g) => g.isPrimary),
    ].where((g) => g.activeSeatsAvailable >= requiredSeats);

    if (withCapacity.isNotEmpty) return withCapacity.first;
    return backupFirst.isNotEmpty ? backupFirst.first : groups.first;
  }

  /// Returns user's joined primary and backup groups.
  Future<(CommuteBackupGroup?, CommuteBackupGroup?)> getUserGroups(
    Session session,
    int userId,
  ) async {
    final memberships = await CommuteBackupGroupMember.db.find(
      session,
      where: (t) => t.userId.equals(userId),
    );
    if (memberships.isEmpty) return (null, null);

    final ids = memberships.map((m) => m.groupId).toSet();
    final groups = await CommuteBackupGroup.db.find(
      session,
      where: (t) => t.id.inSet(ids) & t.isActive.equals(true),
    );
    CommuteBackupGroup? primary;
    CommuteBackupGroup? backup;
    for (final g in groups) {
      if (g.isPrimary && primary == null) {
        primary = g;
      } else if (!g.isPrimary && backup == null) {
        backup = g;
      }
    }
    return (primary, backup);
  }
}
