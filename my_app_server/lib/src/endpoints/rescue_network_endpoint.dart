import 'package:serverpod/serverpod.dart';

import '../auth/auth_guard.dart';
import '../generated/protocol.dart';
import '../services/rescue_network_service.dart';

/// Dynamic Commute Rescue Network endpoint (M3).
class RescueNetworkEndpoint extends Endpoint {
  final RescueNetworkService _service = const RescueNetworkService();

  @override
  bool get requireLogin => true;

  Future<List<CommuteBackupGroup>> listGroups(
    Session session, {
    String? corridorCode,
    CommuterType? commuterType,
  }) async {
    await AuthGuard.requireProfile(session);
    return _service.listGroups(
      session,
      corridorCode: corridorCode,
      commuterType: commuterType,
    );
  }

  Future<BackupGroupDetail> getGroupDetail(Session session, int groupId) async {
    await AuthGuard.requireProfile(session);
    return _service.getGroupDetail(session, groupId);
  }

  Future<CommuteBackupGroup> createGroup(
    Session session, {
    required String name,
    required String corridorCode,
    required CommuterType commuterType,
    required String originLabel,
    required String destinationLabel,
    required String departureWindow,
    bool isPrimary = false,
    bool hasBackupVehicle = false,
    int backupSeatCapacity = 0,
  }) async {
    final creator = await AuthGuard.requireProfile(session);
    return _service.createGroup(
      session,
      creator: creator,
      name: name,
      corridorCode: corridorCode,
      commuterType: commuterType,
      originLabel: originLabel,
      destinationLabel: destinationLabel,
      departureWindow: departureWindow,
      isPrimary: isPrimary,
      hasBackupVehicle: hasBackupVehicle,
      backupSeatCapacity: backupSeatCapacity,
    );
  }

  Future<CommuteBackupGroup> joinGroup(
    Session session, {
    required int groupId,
    bool hasBackupVehicle = false,
    int backupSeatCapacity = 0,
  }) async {
    final user = await AuthGuard.requireProfile(session);
    return _service.joinGroup(
      session,
      user: user,
      groupId: groupId,
      hasBackupVehicle: hasBackupVehicle,
      backupSeatCapacity: backupSeatCapacity,
    );
  }

  Future<void> leaveGroup(Session session, int groupId) async {
    final user = await AuthGuard.requireProfile(session);
    await _service.leaveGroup(session, user: user, groupId: groupId);
  }
}
