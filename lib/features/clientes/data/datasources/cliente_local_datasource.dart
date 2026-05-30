// lib/features/clientes/data/datasources/cliente_local_datasource.dart
import '../../../../core/database/app_database.dart';
abstract class ClienteLocalDataSource {}
class ClienteLocalDataSourceImpl implements ClienteLocalDataSource {
  final AppDatabase database;
  ClienteLocalDataSourceImpl({required this.database});
}
