// ============================================================================
//  lib/core/database/tables/sync_queue_table.dart
// ============================================================================
import 'package:drift/drift.dart';

class SyncQueueTable extends Table {
  IntColumn  get id         => integer().autoIncrement()();
  TextColumn get entityType => text()();
  TextColumn get entityId   => text()();
  TextColumn get operation  => text()(); // create | update | delete
  TextColumn get payload    => text()();
  TextColumn get creadoEn   => text()();
  BoolColumn get synced     => boolean().withDefault(const Constant(false))();
}