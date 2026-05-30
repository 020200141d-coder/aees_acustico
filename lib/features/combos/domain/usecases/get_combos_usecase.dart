// lib/features/combos/domain/usecases/get_combos_usecase.dart
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/combo.dart';
import '../repositories/combo_repository.dart';

class GetCombosUseCase {
  final ComboRepository repository;
  GetCombosUseCase({required this.repository});
  Future<Either<Failure, List<Combo>>> call() => repository.getCombos();
}

class GetComboPorEventoUseCase {
  final ComboRepository repository;
  GetComboPorEventoUseCase({required this.repository});
  Future<Either<Failure, List<Combo>>> call({
    required TipoEvento    evento,
    required RangoPersonas rango,
    required TipoEspacio   espacio,
  }) => repository.getComboPorEvento(
        evento: evento, rango: rango, espacio: espacio);
}