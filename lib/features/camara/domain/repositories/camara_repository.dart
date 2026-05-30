// ============================================================================
//  lib/features/camara/domain/repositories/camara_repository.dart
// ============================================================================
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';

abstract class CamaraRepository {
  Future<Either<Failure, String>> tomarFoto();
  Future<Either<Failure, String>> elegirDeGaleria();
  Future<Either<Failure, String>> subirFotoEquipo(
      String equipoId, String rutaLocal, String tipo);
}