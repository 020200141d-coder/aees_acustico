// lib/features/clientes/domain/repositories/cliente_repository.dart
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/cliente.dart';

abstract class ClienteRepository {
  Future<Either<Failure, List<Cliente>>> getClientes();
  Future<Either<Failure, Cliente>>       getClienteDetail(String id);
  Future<Either<Failure, Cliente>>       crearCliente(Cliente cliente);
}