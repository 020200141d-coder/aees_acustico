// ============================================================================
//  lib/core/database/tables/location_history_table.dart
// ============================================================================
import 'package:drift/drift.dart';

class LocationHistoryTable extends Table {
  IntColumn  get id         => integer().autoIncrement()();
  TextColumn get reservaId  => text()();
  RealColumn get latitud    => real()();
  RealColumn get longitud   => real()();
  TextColumn get timestamp  => text()();
  TextColumn get tipo       => text()(); // entrega | recojo
}
