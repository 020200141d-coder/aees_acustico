import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/cliente.dart';
import '../repositories/cliente_repository.dart';

class GetClientesUseCase {
  final ClienteRepository repository;
  GetClientesUseCase({required this.repository});
  Future<Either<Failure, List<Cliente>>> call() =>
      repository.getClientes();
}