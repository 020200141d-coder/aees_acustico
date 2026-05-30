// ============================================================================
//  lib/features/auth/domain/repositories/auth_repository.dart
// ============================================================================
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';

abstract class AuthRepository {
  Future<Either<Failure, String>> login(String email, String password);
  Future<Either<Failure, void>>   logout();
  Future<Either<Failure, String>> getCurrentUser();
  Future<Either<Failure, bool>>   authenticateBiometric();
}