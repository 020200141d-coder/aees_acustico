import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/equipo.dart';
import '../repositories/equipo_repository.dart';

class GetEquiposDisponiblesUseCase {
  final EquipoRepository repository;
  const GetEquiposDisponiblesUseCase({required this.repository});
  Future<Either<Failure, List<Equipo>>> call({
    required DateTime desde,
    required DateTime hasta,
  }) => repository.getEquiposDisponibles(desde: desde, hasta: hasta);
}