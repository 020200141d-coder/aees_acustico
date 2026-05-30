import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../repositories/camara_repository.dart';

class ElegirDeGaleriaUseCase {
  final CamaraRepository repository;
  ElegirDeGaleriaUseCase(this.repository);
  Future<Either<Failure, String>> call() => repository.elegirDeGaleria();
}

class SubirFotoEquipoUseCase {
  final CamaraRepository repository;
  SubirFotoEquipoUseCase(this.repository);
  Future<Either<Failure, String>> call(
          String equipoId, String rutaLocal, String tipo) =>
      repository.subirFotoEquipo(equipoId, rutaLocal, tipo);
}