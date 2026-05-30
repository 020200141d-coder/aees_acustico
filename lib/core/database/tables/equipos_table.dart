import 'package:drift/drift.dart';

class EquiposTable extends Table {
  TextColumn get id     => text()();
  TextColumn get nombre => text()();
  TextColumn get datos  => text()();
  @override
  Set<Column> get primaryKey => {id};
}