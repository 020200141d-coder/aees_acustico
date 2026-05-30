// ============================================================================
//  lib/features/auth/domain/usecases/firebase_auth_usecases.dart
// ============================================================================
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../repositories/firebase_auth_repository.dart';

class SignInWithGoogleUseCase {
  final FirebaseAuthRepository repository;
  SignInWithGoogleUseCase({required this.repository});
  Future<Either<Failure, String>> call() => repository.signInWithGoogle();
}

class FirebaseSignOutUseCase {
  final FirebaseAuthRepository repository;
  FirebaseSignOutUseCase({required this.repository});
  Future<Either<Failure, void>> call() => repository.signOut();
}