// ============================================================================
//  lib/features/reservas/presentation/pages/reservas_page.dart
// ============================================================================
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';

class ReservasPage extends StatelessWidget {
  const ReservasPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      appBar: AppBar(title: const Text('Reservas')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.go('/reservas/nueva'),
        backgroundColor: AppTheme.primaryColor,
        icon: const Icon(Icons.add, color: AppTheme.bgDark),
        label: const Text('Nueva',
            style: TextStyle(color: AppTheme.bgDark)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          _ReservaCard(
            cliente: 'Juan Pérez',
            equipo: 'Combo Fiesta Grande',
            fechaInicio: '23 may',
            fechaFin: '25 may',
            total: 1840,
            estado: 'Activa',
          ),
          _ReservaCard(
            cliente: 'María García',
            equipo: 'Kit Microfonía x3',
            fechaInicio: '27 may',
            fechaFin: '28 may',
            total: 150,
            estado: 'Pendiente',
          ),
          _ReservaCard(
            cliente: 'Carlos López',
            equipo: 'Generador 5KVA',
            fechaInicio: '20 may',
            fechaFin: '22 may',
            total: 300,
            estado: 'Devuelta',
          ),
        ],
      ),
    );
  }
}

class _ReservaCard extends StatelessWidget {
  final String cliente, equipo, fechaInicio, fechaFin, estado;
  final double total;

  const _ReservaCard({
    required this.cliente,
    required this.equipo,
    required this.fechaInicio,
    required this.fechaFin,
    required this.total,
    required this.estado,
  });

  Color get _estadoColor {
    switch (estado) {
      case 'Activa':    return AppTheme.successColor;
      case 'Pendiente': return AppTheme.warningColor;
      case 'Devuelta':  return AppTheme.textSecondary;
      default:          return AppTheme.errorColor;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(cliente,
                    style: Theme.of(context).textTheme.titleMedium),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: _estadoColor.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                        color: _estadoColor.withOpacity(0.4)),
                  ),
                  child: Text(estado,
                      style: TextStyle(
                          color: _estadoColor,
                          fontSize: 11,
                          fontWeight: FontWeight.w500)),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(equipo,
                style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('$fechaInicio → $fechaFin',
                    style: Theme.of(context).textTheme.bodySmall),
                Text('S/.${total.toStringAsFixed(0)}',
                    style: const TextStyle(
                        color: AppTheme.primaryColor,
                        fontWeight: FontWeight.w600)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}