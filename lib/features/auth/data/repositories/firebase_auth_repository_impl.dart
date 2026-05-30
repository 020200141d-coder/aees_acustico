// ============================================================================
//  lib/features/auth/data/repositories/firebase_auth_repository_impl.dart
// ============================================================================
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../datasources/firebase_auth_datasource.dart';
import '../../domain/repositories/firebase_auth_repository.dart';

class FirebaseAuthRepositoryImpl implements FirebaseAuthRepository {
  final FirebaseAuthDataSource dataSource;
  FirebaseAuthRepositoryImpl({required this.dataSource});

  @override
  Future<Either<Failure, String>> signInWithGoogle() async {
    try {
      final cred = await dataSource.signInWithGoogle();
      return Right(cred.user?.email ?? '');
    } catch (e) {
      return Left(AuthFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> signOut() async {
    try {
      await dataSource.signOut();
      return const Right(null);
    } catch (e) {
      return Left(AuthFailure(message: e.toString()));
    }
  }
}