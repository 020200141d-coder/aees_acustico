// lib/features/reservas/domain/usecases/crear_reserva_usecase.dart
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

class GetReservasUseCase {
  final ReservaRepository repository;
  GetReservasUseCase({required this.repository});
  Future<Either<Failure, List<Reserva>>> call() =>
      repository.getReservas();
}

class GetReservasActivasUseCase {
  final ReservaRepository repository;
  GetReservasActivasUseCase({required this.repository});
  Future<Either<Failure, List<Reserva>>> call() =>
      repository.getReservasActivas();
}

class CancelarReservaUseCase {
  final ReservaRepository repository;
  CancelarReservaUseCase({required this.repository});
  Future<Either<Failure, void>> call(String id) =>
      repository.cancelarReserva(id);
}