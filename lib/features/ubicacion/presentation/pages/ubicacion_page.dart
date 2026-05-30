import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
class UbicacionPage extends StatelessWidget {
  const UbicacionPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppTheme.bgDark,
    appBar: AppBar(title: const Text('Mapa de entregas')),
    body: const Center(child: Text('GPS próximamente')),
  );
}