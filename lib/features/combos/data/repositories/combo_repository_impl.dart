// lib/features/combos/data/repositories/combo_repository_impl.dart
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../datasources/combo_remote_datasource.dart';
import '../../domain/entities/combo.dart';
import '../../domain/repositories/combo_repository.dart';

class ComboRepositoryImpl implements ComboRepository {
  final ComboRemoteDataSource remoteDataSource;
  ComboRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<Combo>>> getCombos() async =>
      const Right([]);

  @override
  Future<Either<Failure, List<Combo>>> getComboPorEvento({
    required TipoEvento evento,
    required RangoPersonas rango,
    required TipoEspacio espacio,
  }) async => const Right([]);
}