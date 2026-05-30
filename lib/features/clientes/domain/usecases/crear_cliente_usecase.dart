import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/cliente.dart';
import '../repositories/cliente_repository.dart';

class CrearClienteUseCase {
  final ClienteRepository repository;
  CrearClienteUseCase({required this.repository});
  Future<Either<Failure, Cliente>> call(Cliente c) =>
      repository.crearCliente(c);
}

class GetClienteDetailUseCase {
  final ClienteRepository repository;
  GetClienteDetailUseCase({required this.repository});
  Future<Either<Failure, Cliente>> call(String id) =>
      repository.getClienteDetail(id);
}