// ============================================================================
//  lib/features/auth/data/datasources/auth_remote_datasource.dart
// ============================================================================
import 'package:dio/dio.dart';

abstract class AuthRemoteDataSource {
  Future<Map<String, dynamic>> login(String email, String password);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Dio client;
  AuthRemoteDataSourceImpl({required this.client});

  @override
  Future<Map<String, dynamic>> login(String email, String password) async {
    // Firebase Auth maneja esto — este datasource es para APIs REST adicionales
    return {'email': email, 'status': 'ok'};
  }
}