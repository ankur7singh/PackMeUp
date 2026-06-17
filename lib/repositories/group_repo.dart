import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar/isar.dart';
import 'package:packmeup/models/travel_group.dart';

// ── Riverpod Providers ───────────────────────────────────────────

/// 1. The local Isar Database Instance (Must be initialized in main.dart)
final isarProvider = Provider<Isar>((ref) => throw UnimplementedError('Initialize Isar in main() first!'));

/// 2. The Repository Instance
final groupRepositoryProvider = Provider<GroupRepository>((ref) {
  return GroupRepository(isar: ref.watch(isarProvider));
});

/// 3. The Stream the UI will listen to (Reads purely from local fast memory)
final localGroupsStreamProvider = StreamProvider<List<TravelGroup>>((ref) {
  final repo = ref.watch(groupRepositoryProvider);
  return repo.watchLocalGroups();
});

// ── Repository Logic ─────────────────────────────────────────────
class GroupRepository {
  final FirebaseFirestore _db;
  final Isar _isar;

  GroupRepository({FirebaseFirestore? firestore, required Isar isar})
      : _db = firestore ?? FirebaseFirestore.instanceFor(app: Firebase.app(), databaseId: 'default'),
        _isar = isar {
    _syncWithFirebase(); // Trigger background sync immediately on boot
  }

  CollectionReference<Map<String, dynamic>> get _groups => _db.collection('groups');

// ── Sync Engine ──────────────────────────────────────────────────
  Future<void> _syncWithFirebase() async {
    try {
      final snap = await _groups.get();
      final cloudGroups = snap.docs.map((d) => TravelGroup.fromMap(d.data(), d.id)).toList();

      await _isar.writeTxn(() async {
        for (var cloudGroup in cloudGroups) {
          // 🔥 FIX: Find the existing local group by its Firebase ID
          final existing = await _isar.travelGroups.filter()
              .firestoreIdEqualTo(cloudGroup.firestoreId)
              .findFirst();

          if (existing != null) {
            // Preserve the stable local ID so JoinedGroups don't lose their reference!
            cloudGroup.id = existing.id;
          }

          await _isar.travelGroups.put(cloudGroup);
        }
      });
    } catch (e) {
      print('Background Sync Failed: $e');
    }
  }

  // ── Local Streams (UI Consumption) ───────────────────────────────
  Stream<List<TravelGroup>> watchLocalGroups() {
    // Reads directly from the local device instantly.
    return _isar.travelGroups.where().watch(fireImmediately: true);
  }

  // ── Create ───────────────────────────────────────────────────────
  Future<void> createGroup(TravelGroup group) async {
    // 1. Optimistic Update: Save to local DB instantly for the user
    int localId = 0;
    await _isar.writeTxn(() async {
      localId = await _isar.travelGroups.put(group);
    });

    // 2. Background Task: Push to Firebase
    try {
      final ref = await _groups.add(group.toMap());

      // 3. Confirm: Update local record with real Firestore ID
      group.firestoreId = ref.id;
      group.id = localId; // Retain Isar ID
      await _isar.writeTxn(() async {
        await _isar.travelGroups.put(group);
      });
    } catch (e) {
      // Handle cloud failure (queue for retry, show error, etc.)
      print('Cloud push failed: $e');
    }
  }

  // ── Delete ───────────────────────────────────────────────────────
  Future<void> deleteGroup(String firestoreId) async {
    // Remove locally
    await _isar.writeTxn(() async {
      await _isar.travelGroups.filter().firestoreIdEqualTo(firestoreId).deleteAll();
    });
    // Remove Cloud
    await _groups.doc(firestoreId).delete();
  }
}