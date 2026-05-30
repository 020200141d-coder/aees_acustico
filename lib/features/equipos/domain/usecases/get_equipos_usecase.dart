import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/equipo.dart';
import '../repositories/equipo_repository.dart';

class GetEquiposUseCase {
  final EquipoRepository repository;
  const GetEquiposUseCase({required this.repository});
  Future<Either<Failure, List<Equipo>>> call() =>
      repository.getEquipos();
}