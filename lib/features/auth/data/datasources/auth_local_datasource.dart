// ============================================================================
//  lib/features/auth/data/datasources/auth_local_datasource.dart
// ============================================================================
import '../../../../core/database/app_database.dart';

abstract class AuthLocalDataSource {
  Future<void> saveUserId(String userId);
  Future<String?> getUserId();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final AppDatabase database;
  AuthLocalDataSourceImpl({required this.database});

  // Guardamos en secure storage vía la DB
  @override
  Future<void> saveUserId(String userId) async {
    // implementar con secure storage
  }

  @override
  Future<String?> getUserId() async => null;
}