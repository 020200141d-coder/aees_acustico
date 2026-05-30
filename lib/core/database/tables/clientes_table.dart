// ============================================================================
//  lib/core/database/tables/clientes_table.dart
// ============================================================================
import 'package:drift/drift.dart';

class ClientesTable extends Table {
  TextColumn get id       => text()();
  TextColumn get nombre   => text()();
  TextColumn get telefono => text()();
  TextColumn get email    => text().nullable()();
  TextColumn get dni      => text().nullable()();
  TextColumn get creadoEn => text()();

  @override
  Set<Column> get primaryKey => {id};
}