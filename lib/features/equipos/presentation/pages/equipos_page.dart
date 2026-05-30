// ============================================================================
//  lib/features/equipos/presentation/pages/equipos_page.dart
// ============================================================================
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';

class EquiposPage extends StatelessWidget {
  const EquiposPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      appBar: AppBar(
        title: const Text('Equipos'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => context.canPop()
              ? context.pop()
              : context.go('/home'),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          _EquipoRow(
            nombre: 'Mezcladora Allen & Heath 16ch',
            categoria: 'Audio',
            precio: 95,
            disponibles: 2,
            total: 2,
          ),
          _EquipoRow(
            nombre: 'Generador 5KVA',
            categoria: 'Eléctrico',
            precio: 150,
            disponibles: 0,
            total: 1,
            fechaLibre: 'Libre 24 may',
          ),
          _EquipoRow(
            nombre: 'PAR LED RGBW x8',
            categoria: 'Iluminación',
            precio: 90,
            disponibles: 1,
            total: 2,
          ),
          _EquipoRow(
            nombre: 'Micrófono Shure SM58',
            categoria: 'Audio',
            precio: 25,
            disponibles: 3,
            total: 3,
          ),
          _EquipoRow(
            nombre: 'Proyector 5000 lm',
            categoria: 'Video',
            precio: 120,
            disponibles: 0,
            total: 1,
            fechaLibre: 'Libre 27 may',
          ),
          _EquipoRow(
            nombre: 'Monitor JBL EON x4',
            categoria: 'Audio',
            precio: 40,
            disponibles: 2,
            total: 4,
          ),
        ],
      ),
    );
  }
}

class _EquipoRow extends StatelessWidget {
  final String  nombre, categoria;
  final double  precio;
  final int     disponibles, total;
  final String? fechaLibre;

  const _EquipoRow({
    required this.nombre,
    required this.categoria,
    required this.precio,
    required this.disponibles,
    required this.total,
    this.fechaLibre,
  });

  Color get _dot {
    if (disponibles == 0)    return AppTheme.errorColor;
    if (disponibles < total) return AppTheme.warningColor;
    return AppTheme.successColor;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            CircleAvatar(radius: 5, backgroundColor: _dot),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(nombre,
                      style: Theme.of(context).textTheme.titleMedium),
                  Text(
                    fechaLibre ?? '$disponibles de $total disponibles',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            Text(
              'S/.${precio.toStringAsFixed(0)}/d',
              style: const TextStyle(
                color: AppTheme.primaryColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}