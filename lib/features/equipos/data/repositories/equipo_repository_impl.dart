import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/equipo.dart';
import '../../domain/repositories/equipo_repository.dart';
import '../datasources/equipo_remote_datasource.dart';
import '../datasources/equipo_local_datasource.dart';

class EquipoRepositoryImpl implements EquipoRepository {
  final EquipoRemoteDataSource remoteDataSource;
  final EquipoLocalDataSource  localDataSource;
  EquipoRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, List<Equipo>>> getEquipos() async =>
      const Right([]);

  @override
  Future<Either<Failure, Equipo>> getEquipoDetail(String id) async =>
      const Left(ServerFailure(message: 'No implementado'));

  @override
  Future<Either<Failure, List<Equipo>>> searchEquipos(String query) async =>
      const Right([]);

  @override
  Future<Either<Failure, List<Equipo>>> getEquiposDisponibles({
    required DateTime desde,
    required DateTime hasta,
  }) async => const Right([]);

  @override
  Future<Either<Failure, String>> subirFotoEquipo({
    required String equipoId,
    required String rutaLocal,
    required String tipoFoto,
  }) async => Right(rutaLocal);
}