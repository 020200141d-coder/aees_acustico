import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
class EquipoDetailPage extends StatelessWidget {
  final String equipoId;
  const EquipoDetailPage({super.key, required this.equipoId});
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppTheme.bgDark,
    appBar: AppBar(title: const Text('Detalle equipo')),
    body: Center(child: Text('ID: $equipoId')),
  );
}