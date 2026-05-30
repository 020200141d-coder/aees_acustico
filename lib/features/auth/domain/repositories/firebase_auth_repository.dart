// ============================================================================
//  lib/features/auth/domain/repositories/firebase_auth_repository.dart
// ============================================================================
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';

abstract class FirebaseAuthRepository {
  Future<Either<Failure, String>> signInWithGoogle();
  Future<Either<Failure, void>>   signOut();
}