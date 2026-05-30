// lib/features/clientes/domain/entities/cliente.dart
import 'package:equatable/equatable.dart';

class Cliente extends Equatable {
  final String  id;
  final String  nombre;
  final String  telefono;
  final String? email;
  final String? dni;
  final DateTime creadoEn;

  const Cliente({
    required this.id,
    required this.nombre,
    required this.telefono,
    this.email,
    this.dni,
    required this.creadoEn,
  });

  @override
  List<Object?> get props => [id, nombre, telefono];
}