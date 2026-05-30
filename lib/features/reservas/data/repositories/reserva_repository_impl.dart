// lib/features/reservas/data/repositories/reserva_repository_impl.dart
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dartz/dartz.dart';
import '../../../../core/database/daos/sync_queue_dao.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/sync/sync_service.dart';
import '../datasources/reserva_remote_datasource.dart';
import '../datasources/reserva_local_datasource.dart';
import '../../domain/entities/reserva.dart';
import '../../domain/repositories/reserva_repository.dart';

class ReservaRepositoryImpl implements ReservaRepository {
  final ReservaRemoteDataSource remoteDataSource;
  final ReservaLocalDataSource  localDataSource;
  final SyncQueueDao            syncQueueDao;
  final Connectivity            connectivity;
  final SyncService             syncService;

  ReservaRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.syncQueueDao,
    required this.connectivity,
    required this.syncService,
  });

  @override
  Future<Either<Failure, Reserva>> crearReserva(Reserva r) async =>
      Right(r);

  @override
  Future<Either<Failure, List<Reserva>>> getReservas() async =>
      const Right([]);

  @override
  Future<Either<Failure, List<Reserva>>> getReservasActivas() async =>
      const Right([]);

  @override
  Future<Either<Failure, void>> cancelarReserva(String id) async =>
      const Right(null);
}