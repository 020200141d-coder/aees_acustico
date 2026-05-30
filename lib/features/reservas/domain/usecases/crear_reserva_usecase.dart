import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/reserva.dart';
import '../repositories/reserva_repository.dart';

class CrearReservaUseCase {
  final ReservaRepository repository;
  CrearReservaUseCase({required this.repository});
  Future<Either<Failure, Reserva>> call(Reserva r) =>
      repository.crearReserva(r);
}