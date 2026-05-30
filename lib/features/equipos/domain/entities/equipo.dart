// ============================================================================
//  lib/features/equipos/domain/entities/equipo.dart
//
//  ENTIDAD  — Equipo audiovisual
//  Capa: Domain (no depende de nada externo)
//
//  Patrón del curso: Equatable para comparación por valor
// ============================================================================

import 'package:equatable/equatable.dart';

/// Categorías de equipos que maneja AeeS Acústico
enum CategoriaEquipo {
  audio,        // micrófonos, mezcladoras, columnas, monitores
  iluminacion,  // PAR LED, cabezas móviles, laser
  video,        // proyectores, pantallas, cámaras
  electrico,    // generadores, cables, multipar
  estructura,   // truss, escenario, rigging
}

/// Estado de disponibilidad del equipo
enum EstadoEquipo {
  disponible,   // libre para reservar
  reservado,    // tiene reserva activa
  mantenimiento,// en reparación
  dado_de_baja, // fuera de servicio
}

class Equipo extends Equatable {
  final String          id;
  final String          nombre;
  final String          descripcion;
  final CategoriaEquipo categoria;
  final EstadoEquipo    estado;
  final int             cantidadTotal;
  final int             cantidadDisponible;
  final double          precioPorDia;
  final String?         fotoUrl;
  final String?         marca;          // opcional — no siempre relevante para el cliente
  final String?         modelo;         // opcional
  final double?         potenciaWatts;  // para cálculo del generador
  final DateTime?       fechaLibreDesde;// cuando está reservado
  final DateTime        creadoEn;
  final DateTime        actualizadoEn;

  const Equipo({
    required this.id,
    required this.nombre,
    required this.descripcion,
    required this.categoria,
    required this.estado,
    required this.cantidadTotal,
    required this.cantidadDisponible,
    required this.precioPorDia,
    this.fotoUrl,
    this.marca,
    this.modelo,
    this.potenciaWatts,
    this.fechaLibreDesde,
    required this.creadoEn,
    required this.actualizadoEn,
  });

  /// Helpers de negocio
  bool get estaDisponible => cantidadDisponible > 0;

  bool estaDisponibleEnFechas(DateTime desde, DateTime hasta) {
    if (cantidadDisponible > 0) return true;
    if (fechaLibreDesde == null) return false;
    return fechaLibreDesde!.isBefore(desde);
  }

  double precioTotal(int dias) => precioPorDia * dias;

  /// CopyWith — para actualizaciones inmutables
  Equipo copyWith({
    String?          id,
    String?          nombre,
    String?          descripcion,
    CategoriaEquipo? categoria,
    EstadoEquipo?    estado,
    int?             cantidadTotal,
    int?             cantidadDisponible,
    double?          precioPorDia,
    String?          fotoUrl,
    String?          marca,
    String?          modelo,
    double?          potenciaWatts,
    DateTime?        fechaLibreDesde,
    DateTime?        creadoEn,
    DateTime?        actualizadoEn,
  }) {
    return Equipo(
      id:                 id                 ?? this.id,
      nombre:             nombre             ?? this.nombre,
      descripcion:        descripcion        ?? this.descripcion,
      categoria:          categoria          ?? this.categoria,
      estado:             estado             ?? this.estado,
      cantidadTotal:      cantidadTotal      ?? this.cantidadTotal,
      cantidadDisponible: cantidadDisponible ?? this.cantidadDisponible,
      precioPorDia:       precioPorDia       ?? this.precioPorDia,
      fotoUrl:            fotoUrl            ?? this.fotoUrl,
      marca:              marca              ?? this.marca,
      modelo:             modelo             ?? this.modelo,
      potenciaWatts:      potenciaWatts      ?? this.potenciaWatts,
      fechaLibreDesde:    fechaLibreDesde    ?? this.fechaLibreDesde,
      creadoEn:           creadoEn           ?? this.creadoEn,
      actualizadoEn:      actualizadoEn      ?? this.actualizadoEn,
    );
  }

  @override
  List<Object?> get props => [
        id, nombre, descripcion, categoria, estado,
        cantidadTotal, cantidadDisponible, precioPorDia,
        fotoUrl, marca, modelo, potenciaWatts,
        fechaLibreDesde, creadoEn, actualizadoEn,
      ];
}