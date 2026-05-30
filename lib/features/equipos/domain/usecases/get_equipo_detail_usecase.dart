import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/equipo.dart';
import '../repositories/equipo_repository.dart';

class GetEquipoDetailUseCase {
  final EquipoRepository repository;
  const GetEquipoDetailUseCase({required this.repository});
  Future<Either<Failure, Equipo>> call(String id) =>
      repository.getEquipoDetail(id);
}