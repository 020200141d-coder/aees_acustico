// lib/features/clientes/domain/usecases/get_clientes_usecase.dart
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/cliente.dart';
import '../repositories/cliente_repository.dart';

class GetClientesUseCase {
  final ClienteRepository repository;
  GetClientesUseCase({required this.repository});
  Future<Either<Failure, List<Cliente>>> call() => repository.getClientes();
}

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