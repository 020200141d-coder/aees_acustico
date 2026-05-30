// lib/features/combos/domain/repositories/combo_repository.dart
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/combo.dart';

abstract class ComboRepository {
  Future<Either<Failure, List<Combo>>> getCombos();
  Future<Either<Failure, List<Combo>>> getComboPorEvento({
    required TipoEvento    evento,
    required RangoPersonas rango,
    required TipoEspacio   espacio,
  });
}