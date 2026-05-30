// ============================================================================
//  lib/core/database/tables/reservas_table.dart
// ============================================================================
import 'package:drift/drift.dart';

class ReservasTable extends Table {
  TextColumn get id             => text()();
  TextColumn get clienteId      => text()();
  TextColumn get clienteNombre  => text()();
  TextColumn get itemsJson      => text()(); // Lista serializada a JSON
  TextColumn get fechaInicio    => text()();
  TextColumn get fechaFin       => text()();
  TextColumn get estado         => text()();
  RealColumn get totalCalculado => real()();
  TextColumn get comboId        => text().nullable()();
  TextColumn get notaEvento     => text().nullable()();
  TextColumn get lugarEntrega   => text().nullable()();
  TextColumn get creadoEn       => text()();

  @override
  Set<Column> get primaryKey => {id};
}