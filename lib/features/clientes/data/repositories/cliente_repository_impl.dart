// lib/features/clientes/data/repositories/cliente_repository_impl.dart
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../datasources/cliente_remote_datasource.dart';
import '../datasources/cliente_local_datasource.dart';
import '../../domain/entities/cliente.dart';
import '../../domain/repositories/cliente_repository.dart';

class ClienteRepositoryImpl implements ClienteRepository {
  final ClienteRemoteDataSource remoteDataSource;
  final ClienteLocalDataSource  localDataSource;

  ClienteRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, List<Cliente>>> getClientes() async =>
      const Right([]);

  @override
  Future<Either<Failure, Cliente>> getClienteDetail(String id) async =>
      const Left(ServerFailure(message: 'No implementado'));

  @override
  Future<Either<Failure, Cliente>> crearCliente(Cliente c) async =>
      Right(c);
}