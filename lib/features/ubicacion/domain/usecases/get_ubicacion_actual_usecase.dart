import 'package:dartz/dartz.dart';
import 'package:geolocator/geolocator.dart';
import '../../../../core/error/failures.dart';
import '../repositories/ubicacion_repository.dart';

class GetUbicacionActualUseCase {
  final UbicacionRepository repository;
  GetUbicacionActualUseCase(this.repository);
  Future<Either<Failure, Position>> call() =>
      repository.getUbicacionActual();
}