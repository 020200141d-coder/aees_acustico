// lib/features/reservas/data/datasources/reserva_local_datasource.dart
import '../../../../core/database/app_database.dart';
abstract class ReservaLocalDataSource {}
class ReservaLocalDataSourceImpl implements ReservaLocalDataSource {
  final AppDatabase database;
  ReservaLocalDataSourceImpl({required this.database});
}