// ============================================================================
//  lib/features/auth/domain/usecases/authenticate_biometric_usecase.dart
// ============================================================================
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../repositories/auth_repository.dart';

class AuthenticateBiometricUseCase {
  final AuthRepository repository;
  AuthenticateBiometricUseCase(this.repository);
  Future<Either<Failure, bool>> call() => repository.authenticateBiometric();
}