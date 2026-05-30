// ============================================================================
//  lib/features/auth/domain/usecases/login_usecase.dart
// ============================================================================
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../repositories/auth_repository.dart';

class LoginUseCase {
  final AuthRepository repository;
  LoginUseCase({required this.repository});
  Future<Either<Failure, String>> call(String email, String password) =>
      repository.login(email, password);
}