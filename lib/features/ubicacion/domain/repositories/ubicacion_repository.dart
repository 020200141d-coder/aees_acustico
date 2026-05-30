// ============================================================================
//  lib/features/ubicacion/domain/repositories/ubicacion_repository.dart
// ============================================================================
import 'package:dartz/dartz.dart';
import 'package:geolocator/geolocator.dart';
import '../../../../core/error/failures.dart';

abstract class UbicacionRepository {
  Future<Either<Failure, Position>> getUbicacionActual();
  Stream<Position>                  watchUbicacion();
  Future<Either<Failure, void>>     registrarEntrega(
      String reservaId, double lat, double lng);
}