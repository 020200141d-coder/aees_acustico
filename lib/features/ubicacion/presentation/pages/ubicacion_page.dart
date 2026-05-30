// ============================================================================
//  lib/features/ubicacion/presentation/pages/ubicacion_page.dart
// ============================================================================
import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class UbicacionPage extends StatelessWidget {
  const UbicacionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      appBar: AppBar(title: const Text('Mapa de entregas')),
      body: Column(
        children: [
          Expanded(
            child: Container(
              color: AppTheme.bgSurface,
              child: const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.map_outlined,
                        size: 64, color: AppTheme.textSecondary),
                    SizedBox(height: 12),
                    Text('Mapa GPS próximamente',
                        style: TextStyle(
                            color: AppTheme.textSecondary)),
                  ],
                ),
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            color: AppTheme.bgCard,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Entregas activas',
                    style: TextStyle(
                        color: AppTheme.textPrimary,
                        fontWeight: FontWeight.w500)),
                const SizedBox(height: 8),
                _EntregaRow(
                  cliente: 'Juan Pérez',
                  equipo: 'Combo Fiesta Grande',
                  direccion: 'Av. La Marina 1234, Lima',
                ),
                _EntregaRow(
                  cliente: 'María García',
                  equipo: 'Kit Microfonía x3',
                  direccion: 'Jr. Huallaga 456, Lima',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EntregaRow extends StatelessWidget {
  final String cliente, equipo, direccion;
  const _EntregaRow({
    required this.cliente,
    required this.equipo,
    required this.direccion,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 6),
      child: ListTile(
        leading: const Icon(Icons.location_on,
            color: AppTheme.primaryColor),
        title: Text(cliente,
            style: const TextStyle(
                color: AppTheme.textPrimary,
                fontWeight: FontWeight.w500,
                fontSize: 13)),
        subtitle: Text('$equipo\n$direccion',
            style: const TextStyle(
                color: AppTheme.textSecondary, fontSize: 11)),
        isThreeLine: true,
      ),
    );
  }
}