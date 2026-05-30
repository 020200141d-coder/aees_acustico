import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
class EquiposPage extends StatelessWidget {
  const EquiposPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppTheme.bgDark,
    appBar: AppBar(title: const Text('Equipos')),
    body: const Center(child: Text('Inventario')),
  );
}