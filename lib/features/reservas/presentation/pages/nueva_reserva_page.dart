import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
class NuevaReservaPage extends StatelessWidget {
  final String? equipoId;
  final String? comboId;
  const NuevaReservaPage({super.key, this.equipoId, this.comboId});
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppTheme.bgDark,
    appBar: AppBar(title: const Text('Nueva Reserva')),
    body: Center(child: Text('Equipo: $equipoId | Combo: $comboId')),
  );
}