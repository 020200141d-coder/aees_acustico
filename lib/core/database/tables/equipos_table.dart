// ============================================================================
//  lib/core/database/tables/equipos_table.dart
// ============================================================================
import 'package:drift/drift.dart';

class EquiposTable extends Table {
  TextColumn  get id          => text()();
  TextColumn  get nombre      => text()();
  TextColumn  get descripcion => text()();
  TextColumn  get categoria   => text()();
  TextColumn  get estado      => text()();
  IntColumn   get cantidadTotal      => integer()();
  IntColumn   get cantidadDisponible => integer()();
  RealColumn  get precioPorDia => real()();
  TextColumn  get fotoUrl     => text().nullable()();
  TextColumn  get marca       => text().nullable()();
  TextColumn  get modelo      => text().nullable()();
  RealColumn  get potenciaWatts => real().nullable()();
  TextColumn  get fechaLibreDesde => text().nullable()();
  TextColumn  get creadoEn    => text()();
  TextColumn  get actualizadoEn => text()();

  @override
  Set<Column> get primaryKey => {id};
}

// DAO para equipos
class EquiposTableDao extends DatabaseAccessor<dynamic> {
  EquiposTableDao(super.db);
}