// ============================================================================
//  lib/core/error/failures.dart
//
//  Patrón del curso: Either<Failure, T> con dartz
// ============================================================================

import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final String message;
  const Failure({required this.message});

  @override
  List<Object?> get props => [message];
}

// Red / Firebase
class ServerFailure extends Failure {
  const ServerFailure({required super.message});
}

// SQLite local
class CacheFailure extends Failure {
  const CacheFailure({required super.message});
}

// Sin conexión
class NetworkFailure extends Failure {
  const NetworkFailure({super.message = 'Sin conexión a internet'});
}

// Auth / permisos
class AuthFailure extends Failure {
  const AuthFailure({required super.message});
}

// Biometría
class BiometricFailure extends Failure {
  const BiometricFailure({required super.message});
}

// Cámara / galería
class CameraFailure extends Failure {
  const CameraFailure({required super.message});
}

// GPS / permisos de ubicación
class LocationFailure extends Failure {
  const LocationFailure({required super.message});
}

// Equipo no disponible en esa fecha
class DisponibilidadFailure extends Failure {
  const DisponibilidadFailure({required super.message});
}

// Genérico
class UnexpectedFailure extends Failure {
  const UnexpectedFailure({super.message = 'Error inesperado'});
}
