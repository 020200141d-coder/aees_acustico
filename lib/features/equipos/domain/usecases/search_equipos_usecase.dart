import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/equipo.dart';
import '../repositories/equipo_repository.dart';

class SearchEquiposUseCase {
  final EquipoRepository repository;
  const SearchEquiposUseCase({required this.repository});
  Future<Either<Failure, List<Equipo>>> call(String query) =>
      repository.searchEquipos(query);
}