// ============================================================================
//  lib/features/combos/domain/entities/combo.dart
//
//  ENTIDAD  — Combo / Kit de equipos predefinido
//  La IA de Gemini sugiere combos según tipo de evento y cantidad de personas
// ============================================================================

import 'package:equatable/equatable.dart';

enum TipoEvento {
  concierto,
  matrimonio,
  corporativo,
  graduacion,
  conferencia,
  teatro,
  otro,
}

enum TipoEspacio {
  interior,
  exterior,
  mixto,
}

enum RangoPersonas {
  hasta50,       // reunión pequeña
  entre50y150,   // evento mediano
  entre150y300,  // evento grande
  mas300,        // producción mayor
}

enum NivelCombo {
  esencial,   // económico — lo básico
  fiesta,     // recomendado — el más pedido
  produccion, // premium — profesional
}

class ItemCombo extends Equatable {
  final String equipoId;
  final String nombrePublico;   // nombre sin tecnicismos
  final String descripcionSimple; // "Para que se escuche en todo el lugar"
  final int    cantidad;
  final double precioPorDia;

  const ItemCombo({
    required this.equipoId,
    required this.nombrePublico,
    required this.descripcionSimple,
    required this.cantidad,
    required this.precioPorDia,
  });

  @override
  List<Object?> get props => [equipoId, cantidad];
}

class Combo extends Equatable {
  final String           id;
  final String           nombre;           // "Combo Fiesta Grande"
  final String           tagline;          // "El más pedido para conciertos"
  final NivelCombo       nivel;
  final List<TipoEvento> eventosIdeal;     // para qué eventos aplica
  final TipoEspacio      espacio;
  final RangoPersonas    rangoPersonas;
  final List<ItemCombo>  items;
  final double           precioPorDia;     // precio total del combo / día
  final bool             incluyeTecnico;
  final bool             incluyeTransporte;
  final String?          notaIA;           // explicación que da Gemini

  const Combo({
    required this.id,
    required this.nombre,
    required this.tagline,
    required this.nivel,
    required this.eventosIdeal,
    required this.espacio,
    required this.rangoPersonas,
    required this.items,
    required this.precioPorDia,
    this.incluyeTecnico    = false,
    this.incluyeTransporte = false,
    this.notaIA,
  });

  double precioTotal(int dias) => precioPorDia * dias;

  int get cantidadEquipos => items.fold(0, (s, i) => s + i.cantidad);

  @override
  List<Object?> get props => [id, nombre, nivel, rangoPersonas];
}
