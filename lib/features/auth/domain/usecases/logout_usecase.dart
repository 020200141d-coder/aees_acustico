// ============================================================================
//  lib/features/auth/domain/usecases/logout_usecase.dart
// ============================================================================
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../repositories/auth_repository.dart';

class LogoutUseCase {
  final AuthRepository repository;
  LogoutUseCase({required this.repository});
  Future<Either<Failure, void>> call() => repository.logout();
}