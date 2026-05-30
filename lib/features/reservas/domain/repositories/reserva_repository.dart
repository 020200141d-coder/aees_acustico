// lib/features/reservas/domain/repositories/reserva_repository.dart
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/reserva.dart';

abstract class ReservaRepository {
  Future<Either<Failure, Reserva>>       crearReserva(Reserva reserva);
  Future<Either<Failure, List<Reserva>>> getReservas();
  Future<Either<Failure, List<Reserva>>> getReservasActivas();
  Future<Either<Failure, void>>          cancelarReserva(String id);
}