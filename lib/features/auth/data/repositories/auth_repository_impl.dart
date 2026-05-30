// ============================================================================
//  lib/features/auth/data/repositories/auth_repository_impl.dart
// ============================================================================
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../datasources/auth_remote_datasource.dart';
import '../datasources/auth_local_datasource.dart';
import '../datasources/biometric_datasource.dart';
import '../../domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource   remoteDataSource;
  final AuthLocalDataSource    localDataSource;
  final BiometricDataSource    biometricDataSource;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.biometricDataSource,
  });

  @override
  Future<Either<Failure, String>> login(String email, String password) async {
    try {
      final result = await remoteDataSource.login(email, password);
      return Right(result['email'] as String);
    } catch (e) {
      return Left(AuthFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await localDataSource.saveUserId('');
      return const Right(null);
    } catch (e) {
      return Left(AuthFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, String>> getCurrentUser() async {
    try {
      final id = await localDataSource.getUserId();
      return Right(id ?? '');
    } catch (e) {
      return Left(AuthFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> authenticateBiometric() async {
    try {
      final result = await biometricDataSource.authenticate();
      return Right(result);
    } catch (e) {
      return Left(BiometricFailure(message: e.toString()));
    }
  }
}