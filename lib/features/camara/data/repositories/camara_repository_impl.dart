// ============================================================================
//  lib/features/camara/data/repositories/camara_repository_impl.dart
// ============================================================================
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../datasources/camara_datasource.dart';
import '../../domain/repositories/camara_repository.dart';

class CamaraRepositoryImpl implements CamaraRepository {
  final CamaraDataSource _ds;
  CamaraRepositoryImpl(this._ds);

  @override
  Future<Either<Failure, String>> tomarFoto() async {
    try {
      final file = await _ds.tomarFoto();
      if (file == null) return const Left(CameraFailure(message: 'Cancelado'));
      return Right(file.path);
    } catch (e) {
      return Left(CameraFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, String>> elegirDeGaleria() async {
    try {
      final file = await _ds.elegirDeGaleria();
      if (file == null) return const Left(CameraFailure(message: 'Cancelado'));
      return Right(file.path);
    } catch (e) {
      return Left(CameraFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, String>> subirFotoEquipo(
      String equipoId, String rutaLocal, String tipo) async {
    // TODO: subir a Firebase Storage
    return Right(rutaLocal);
  }
}