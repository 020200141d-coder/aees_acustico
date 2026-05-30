// ============================================================================
//  lib/features/reservas/domain/entities/reserva.dart
//
//  ENTIDAD  — Reserva / Rental de equipos
//  Capa: Domain
// ============================================================================

import 'package:equatable/equatable.dart';

enum EstadoReserva {
  pendiente,   // creada, sin confirmar pago
  confirmada,  // pagada / aprobada
  activa,      // equipos entregados
  devuelta,    // equipos devueltos OK
  con_retraso, // pasó la fecha de devolución
  cancelada,
}

class ItemReserva extends Equatable {
  final String equipoId;
  final String equipoNombre;
  final int    cantidad;
  final double precioPorDia;

  const ItemReserva({
    required this.equipoId,
    required this.equipoNombre,
    required this.cantidad,
    required this.precioPorDia,
  });

  double subtotal(int dias) => precioPorDia * cantidad * dias;

  @override
  List<Object?> get props => [equipoId, cantidad, precioPorDia];
}

class Reserva extends Equatable {
  final String          id;
  final String          clienteId;
  final String          clienteNombre;
  final List<ItemReserva> items;
  final DateTime        fechaInicio;
  final DateTime        fechaFin;
  final EstadoReserva   estado;
  final double          totalCalculado;
  final String?         comboId;        // si viene de un combo IA
  final String?         notaEvento;     // tipo de evento descrito por el cliente
  final String?         lugarEntrega;
  final double?         latEntrega;
  final double?         lngEntrega;
  final List<String>    fotosEntrega;   // URLs en Firebase Storage
  final List<String>    fotosDEvolucion;
  final DateTime        creadoEn;

  const Reserva({
    required this.id,
    required this.clienteId,
    required this.clienteNombre,
    required this.items,
    required this.fechaInicio,
    required this.fechaFin,
    required this.estado,
    required this.totalCalculado,
    this.comboId,
    this.notaEvento,
    this.lugarEntrega,
    this.latEntrega,
    this.lngEntrega,
    this.fotosEntrega        = const [],
    this.fotosDEvolucion     = const [],
    required this.creadoEn,
  });

  /// Duración en días
  int get dias => fechaFin.difference(fechaInicio).inDays.clamp(1, 999);

  /// Total recalculado desde los items
  double get totalReal =>
      items.fold(0, (sum, item) => sum + item.subtotal(dias));

  bool get estaVencida =>
      estado == EstadoReserva.activa &&
      DateTime.now().isAfter(fechaFin);

  @override
  List<Object?> get props => [
        id, clienteId, items, fechaInicio, fechaFin,
        estado, totalCalculado, creadoEn,
      ];
}