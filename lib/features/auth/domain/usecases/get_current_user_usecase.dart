// ============================================================================
//  lib/features/auth/domain/usecases/get_current_user_usecase.dart
// ============================================================================
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../repositories/auth_repository.dart';

class GetCurrentUserUseCase {
  final AuthRepository repository;
  GetCurrentUserUseCase({required this.repository});
  Future<Either<Failure, String>> call() => repository.getCurrentUser();
}