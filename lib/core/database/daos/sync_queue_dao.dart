import 'package:drift/drift.dart';
import '../app_database.dart';

class SyncQueueDao {
  final AppDatabase db;
  SyncQueueDao(this.db);

  Future<List<SyncQueueTableData>> getPending() =>
      (db.select(db.syncQueueTable)
            ..where((t) => t.synced.equals(false)))
          .get();

  Future<int> insertItem(String payload) =>
      db.into(db.syncQueueTable).insert(
            SyncQueueTableCompanion.insert(
              entityType: 'general',
              entityId:   '',
              operation:  'create',
              payload:    payload,
              creadoEn:   DateTime.now().toIso8601String(),
            ),
          );

  Future<void> markSynced(int id) =>
      (db.update(db.syncQueueTable)
            ..where((t) => t.id.equals(id)))
          .write(const SyncQueueTableCompanion(
              synced: Value(true)));
}