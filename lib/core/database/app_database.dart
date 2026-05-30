// ============================================================================
// lib/core/database/app_database.dart
// ============================================================================
import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import 'tables/equipos_table.dart';
import 'tables/reservas_table.dart';
import 'tables/clientes_table.dart';
import 'tables/sync_queue_table.dart';
import 'tables/location_history_table.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    EquiposTable,
    ReservasTable,
    ClientesTable,
    SyncQueueTable,
    LocationHistoryTable,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  static QueryExecutor _openConnection() {
    return driftDatabase(name: 'aees_acustico_db');
  }
}