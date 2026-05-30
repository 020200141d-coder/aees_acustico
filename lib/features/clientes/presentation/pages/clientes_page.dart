// ============================================================================
//  lib/features/clientes/presentation/pages/clientes_page.dart
// ============================================================================
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';

class ClientesPage extends StatelessWidget {
  const ClientesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      appBar: AppBar(
        title: const Text('Clientes'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person_add_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _ClienteCard(
            nombre: 'Juan Pérez',
            telefono: '999 888 777',
            reservas: 3,
            onTap: () => context.go('/clientes/1'),
          ),
          _ClienteCard(
            nombre: 'María García',
            telefono: '987 654 321',
            reservas: 1,
            onTap: () => context.go('/clientes/2'),
          ),
          _ClienteCard(
            nombre: 'Carlos López',
            telefono: '911 222 333',
            reservas: 5,
            onTap: () => context.go('/clientes/3'),
          ),
        ],
      ),
    );
  }
}

class _ClienteCard extends StatelessWidget {
  final String nombre, telefono;
  final int    reservas;
  final VoidCallback onTap;

  const _ClienteCard({
    required this.nombre,
    required this.telefono,
    required this.reservas,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: AppTheme.primaryColor.withOpacity(0.2),
          child: Text(
            nombre[0],
            style: const TextStyle(
                color: AppTheme.primaryColor,
                fontWeight: FontWeight.w600),
          ),
        ),
        title: Text(nombre,
            style: Theme.of(context).textTheme.titleMedium),
        subtitle: Text(telefono,
            style: Theme.of(context).textTheme.bodySmall),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('$reservas',
                style: const TextStyle(
                    color: AppTheme.primaryColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 16)),
            const Text('reservas',
                style: TextStyle(
                    color: AppTheme.textSecondary,
                    fontSize: 10)),
          ],
        ),
        onTap: onTap,
      ),
    );
  }
}