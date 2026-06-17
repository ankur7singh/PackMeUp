import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar/isar.dart';
import 'package:packmeup/models/joined_group_isar.dart';
import 'package:packmeup/repositories/group_repo.dart';
import 'package:packmeup/main.dart';
import 'package:packmeup/manage_group.dart';// Or wherever your isarProvider is defined

// ── Repository Provider ──
final joinedGroupRepositoryProvider = Provider<JoinedGroupRepository>((ref) {
  return JoinedGroupRepository(isar: ref.watch(isarProvider));
});

// ── Stream Provider for UI ──
final joinedGroupsStreamProvider = StreamProvider<List<JoinedGroup>>((ref) {
  final repo = ref.watch(joinedGroupRepositoryProvider);
  return repo.watchJoinedGroups();
});

class JoinedGroupRepository {
  final Isar _isar;

  JoinedGroupRepository({required Isar isar}) : _isar = isar;

  // Watch local joined groups instantly just like watchLocalGroups
  Stream<List<JoinedGroup>> watchJoinedGroups() {
    return _isar.joinedGroups.where().watch(fireImmediately: true);
  }

  // Save the application to Isar
  Future<void> joinGroup(JoinedGroup joinedGroup) async {
    await _isar.writeTxn(() async {
      await _isar.joinedGroups.put(joinedGroup);
    });
  }
}