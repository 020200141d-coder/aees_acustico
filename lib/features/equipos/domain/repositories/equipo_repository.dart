// ============================================================================
//  lib/features/equipos/domain/repositories/equipo_repository.dart
// ============================================================================

import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/equipo.dart';

abstract class EquipoRepository {
  /// Todos los equipos (local primero, luego sincroniza remoto)
  Future<Either<Failure, List<Equipo>>> getEquipos();

  /// Detalle de un equipo
  Future<Either<Failure, Equipo>> getEquipoDetail(String id);

  /// Búsqueda por nombre o categoría
  Future<Either<Failure, List<Equipo>>> searchEquipos(String query);

  /// Solo equipos disponibles en un rango de fechas
  Future<Either<Failure, List<Equipo>>> getEquiposDisponibles({
    required DateTime desde,
    required DateTime hasta,
  });

  /// Actualizar foto del equipo en Firebase Storage
  Future<Either<Failure, String>> subirFotoEquipo({
    required String equipoId,
    required String rutaLocal,
    required String tipoFoto, // 'catalogo' | 'estado_inicial' | 'estado_final'
  });
}