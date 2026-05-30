import 'package:drift/drift.dart';
import '../app_database.dart';

class LocationHistoryDao {
  final AppDatabase db;
  LocationHistoryDao(this.db);

  Future<List<LocationHistoryTableData>> getByReserva(
      String reservaId) =>
      (db.select(db.locationHistoryTable)
            ..where((t) => t.reservaId.equals(reservaId)))
          .get();

  Future<int> insertLocation({
    required String reservaId,
    required double lat,
    required double lng,
  }) =>
      db.into(db.locationHistoryTable).insert(
            LocationHistoryTableCompanion.insert(
              reservaId: reservaId,
              latitud:   lat,
              longitud:  lng,
              timestamp: DateTime.now().toIso8601String(),
              tipo:      'entrega',
            ),
          );
}