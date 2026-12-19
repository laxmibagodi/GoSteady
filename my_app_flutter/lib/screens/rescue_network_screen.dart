// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_app_client/my_app_client.dart';

import '../state/ridesure_controller.dart';
import '../theme/ridesure_theme.dart';
import '../widgets/common_widgets.dart';

class RescueNetworkScreen extends StatelessWidget {
  final RideSureController controller;

  const RescueNetworkScreen({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final c = controller;
    return Scaffold(
      appBar: AppBar(title: const Text('Commute Rescue Network')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openCreateGroupSheet(context, c),
        icon: const Icon(Icons.group_add_rounded),
        label: const Text('New Group'),
      ),
      body: RefreshIndicator(
        onRefresh: c.loadAll,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: RideSureColors.emeraldSoft,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: RideSureColors.emerald.withValues(alpha: 0.3),
                ),
              ),
              child: const Row(
                children: [
                  Icon(Icons.groups_rounded, color: RideSureColors.emerald),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'When individual backup rides run out of seats, the Rescue Network activates recurring corridor groups with reserve capacity.',
                      style: TextStyle(
                        fontSize: 12.5,
                        color: RideSureColors.navy,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            ...c.backupGroups.map(
              (g) => Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: RideSureColors.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: RideSureColors.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                g.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 15,
                                  color: RideSureColors.navy,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '${g.originLabel} → ${g.destinationLabel}',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: RideSureColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        StatusPill(
                          label: g.isPrimary ? 'PRIMARY' : 'BACKUP',
                          color: g.isPrimary
                              ? RideSureColors.mobility
                              : RideSureColors.emerald,
                          backgroundColor: g.isPrimary
                              ? RideSureColors.mobilitySoft
                              : RideSureColors.emeraldSoft,
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: [
                        StatusPill(
                          label: g.corridorCode,
                          color: RideSureColors.navySoft,
                          backgroundColor: RideSureColors.background,
                        ),
                        StatusPill(
                          label: g.departureWindow,
                          color: RideSureColors.navySoft,
                          backgroundColor: RideSureColors.background,
                          icon: Icons.schedule_rounded,
                        ),
                        StatusPill(
                          label: '${g.activeSeatsAvailable} backup seats',
                          color: RideSureColors.emerald,
                          backgroundColor: RideSureColors.emeraldSoft,
                          icon: Icons.event_seat_rounded,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        OutlinedButton(
                          onPressed: () => _showGroupDetail(context, c, g),
                          child: const Text('Details'),
                        ),
                        const SizedBox(width: 8),
                        FilledButton(
                          onPressed: () async {
                            final ok = await c.joinGroup(g.id!);
                            if (context.mounted) {
                              showRideSureToast(
                                context,
                                ok
                                    ? 'Joined "${g.name}"!'
                                    : (c.errorMessage ?? 'Could not join.'),
                                isSuccess: ok,
                                isError: !ok,
                              );
                            }
                          },
                          child: const Text('Join Group'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openCreateGroupSheet(BuildContext context, RideSureController c) {
    final nameCtrl = TextEditingController(text: 'Evening Campus Rescue Pod');
    final originCtrl = TextEditingController(text: 'IIIT Hyderabad');
    final destCtrl = TextEditingController(text: 'Madhapur Metro');
    final windowCtrl = TextEditingController(text: '17:30 – 18:00');
    CommuterType type = CommuterType.college;
    bool hasVehicle = true;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: RideSureColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) => Padding(
          padding: EdgeInsets.fromLTRB(
            20,
            20,
            20,
            MediaQuery.of(ctx).viewInsets.bottom + 24,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Create Backup Commute Group',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: RideSureColors.navy,
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(labelText: 'Group Name'),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<CommuterType>(
                  initialValue: type,
                  decoration: const InputDecoration(labelText: 'Commuter Type'),
                  items: const [
                    DropdownMenuItem(
                      value: CommuterType.college,
                      child: Text('College'),
                    ),
                    DropdownMenuItem(
                      value: CommuterType.office,
                      child: Text('Office'),
                    ),
                  ],
                  onChanged: (v) {
                    if (v != null) setSheetState(() => type = v);
                  },
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: originCtrl,
                  decoration: const InputDecoration(labelText: 'Origin Area'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: destCtrl,
                  decoration: const InputDecoration(labelText: 'Destination'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: windowCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Departure Window',
                  ),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  value: hasVehicle,
                  onChanged: (v) => setSheetState(() => hasVehicle = v),
                  title: const Text('Offer backup vehicle seats (3)'),
                ),
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: () async {
                    final ok = await c.createGroup(
                      name: nameCtrl.text,
                      corridorCode: type == CommuterType.office
                          ? 'HYD-BAN-HITEC'
                          : 'HYD-JUB-IIIT',
                      commuterType: type,
                      originLabel: originCtrl.text,
                      destinationLabel: destCtrl.text,
                      departureWindow: windowCtrl.text,
                      hasBackupVehicle: hasVehicle,
                      seatCapacity: hasVehicle ? 3 : 0,
                    );
                    if (!context.mounted) return;
                    Navigator.pop(ctx);
                    showRideSureToast(
                      context,
                      ok ? 'Backup group created!' : (c.errorMessage ?? 'Failed'),
                      isSuccess: ok,
                      isError: !ok,
                    );
                  },
                  child: const Text('Create Group'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showGroupDetail(
    BuildContext context,
    RideSureController c,
    CommuteBackupGroup group,
  ) async {
    final detail = await c.loadGroupDetail(group.id!);
    if (!context.mounted || detail == null) return;

    showModalBottomSheet<void>(
      context: context,
      backgroundColor: RideSureColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                detail.group.name,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: RideSureColors.navy,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${detail.members.length}/${detail.group.maxMembers} members • ${detail.group.activeSeatsAvailable} backup seats active',
                style: GoogleFonts.jetBrainsMono(
                  fontSize: 11.5,
                  color: RideSureColors.textSecondary,
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                'Members',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: RideSureColors.navy,
                ),
              ),
              const SizedBox(height: 6),
              ...detail.members.map(
                (m) => ListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(
                    backgroundColor: RideSureColors.mobilitySoft,
                    child: Icon(
                      m.hasBackupVehicle
                          ? Icons.directions_car_rounded
                          : Icons.person_rounded,
                      size: 16,
                      color: RideSureColors.mobility,
                    ),
                  ),
                  title: Text(
                    detail.memberNames[m.userId] ?? 'Commuter #${m.userId}',
                  ),
                  subtitle: Text(
                    m.hasBackupVehicle
                        ? '${m.memberRole} • ${m.backupSeatCapacity} backup seats'
                        : m.memberRole,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              OutlinedButton(
                onPressed: () async {
                  Navigator.pop(ctx);
                  await c.leaveGroup(group.id!);
                },
                child: const Text('Leave Group'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
