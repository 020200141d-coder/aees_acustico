// ============================================================================
//  lib/features/equipos/domain/usecases/
//
//  Patrón del curso: UseCase con método call() + Either<Failure, T>
// ============================================================================

import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/equipo.dart';
import '../repositories/equipo_repository.dart';

// ── GetEquiposUseCase ────────────────────────────────────────────────────────
class GetEquiposUseCase {
  final EquipoRepository repository;
  const GetEquiposUseCase({required this.repository});

  Future<Either<Failure, List<Equipo>>> call() =>
      repository.getEquipos();
}

// ── GetEquipoDetailUseCase ───────────────────────────────────────────────────
class GetEquipoDetailUseCase {
  final EquipoRepository repository;
  const GetEquipoDetailUseCase({required this.repository});

  Future<Either<Failure, Equipo>> call(String id) =>
      repository.getEquipoDetail(id);
}

// ── SearchEquiposUseCase ─────────────────────────────────────────────────────
class SearchEquiposUseCase {
  final EquipoRepository repository;
  const SearchEquiposUseCase({required this.repository});

  Future<Either<Failure, List<Equipo>>> call(String query) =>
      repository.searchEquipos(query);
}

// ── GetEquiposDisponiblesUseCase ─────────────────────────────────────────────
class GetEquiposDisponiblesUseCase {
  final EquipoRepository repository;
  const GetEquiposDisponiblesUseCase({required this.repository});

  Future<Either<Failure, List<Equipo>>> call({
    required DateTime desde,
    required DateTime hasta,
  }) =>
      repository.getEquiposDisponibles(desde: desde, hasta: hasta);
}