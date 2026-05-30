// ============================================================================
//  lib/features/ubicacion/domain/usecases/get_ubicacion_actual_usecase.dart
// ============================================================================
import 'package:dartz/dartz.dart';
import 'package:geolocator/geolocator.dart';
import '../../../../core/error/failures.dart';
import '../repositories/ubicacion_repository.dart';

class GetUbicacionActualUseCase {
  final UbicacionRepository repository;
  GetUbicacionActualUseCase(this.repository);
  Future<Either<Failure, Position>> call() => repository.getUbicacionActual();
}

class WatchUbicacionUseCase {
  final UbicacionRepository repository;
  WatchUbicacionUseCase(this.repository);
  Stream<Position> call() => repository.watchUbicacion();
}

class RegistrarEntregaUseCase {
  final UbicacionRepository repository;
  RegistrarEntregaUseCase(this.repository);
  Future<Either<Failure, void>> call(
          String reservaId, double lat, double lng) =>
      repository.registrarEntrega(reservaId, lat, lng);
}