// ============================================================================
//  lib/features/ubicacion/data/repositories/ubicacion_repository_impl.dart
// ============================================================================
import 'package:dartz/dartz.dart';
import 'package:geolocator/geolocator.dart';
import '../../../../core/error/failures.dart';
import '../datasources/ubicacion_datasource.dart';
import '../../domain/repositories/ubicacion_repository.dart';

class UbicacionRepositoryImpl implements UbicacionRepository {
  final UbicacionDataSource _ds;
  UbicacionRepositoryImpl(this._ds);

  @override
  Future<Either<Failure, Position>> getUbicacionActual() async {
    try {
      final pos = await _ds.getCurrentPosition();
      return Right(pos);
    } catch (e) {
      return Left(LocationFailure(message: e.toString()));
    }
  }

  @override
  Stream<Position> watchUbicacion() => _ds.watchPosition();

  @override
  Future<Either<Failure, void>> registrarEntrega(
      String reservaId, double lat, double lng) async {
    return const Right(null);
  }
}