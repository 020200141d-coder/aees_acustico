import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = FirebaseAuth.instance.currentUser;
    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('AeeS Acústico',
                style: Theme.of(context).textTheme.titleLarge
                    ?.copyWith(color: AppTheme.primaryColor)),
            Text(user?.email ?? 'Bienvenido',
                style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Cerrar sesión',
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              if (context.mounted) context.go('/');
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Resumen de hoy',
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 10),
            Row(children: [
              Expanded(child: _StatCard(
                label: 'Equipos',
                icono: Icons.inventory_2_outlined,
                color: AppTheme.primaryColor,
                stream: FirebaseFirestore.instance
                    .collection('equipos').snapshots(),
                onTap: () => context.go('/equipos'),
              )),
              const SizedBox(width: 8),
              Expanded(child: _StatCard(
                label: 'Reservas activas',
                icono: Icons.calendar_today_outlined,
                color: AppTheme.successColor,
                stream: FirebaseFirestore.instance
                    .collection('reservas')
                    .where('estado', isEqualTo: 'activa')
                    .snapshots(),
                onTap: () => context.go('/reservas'),
              )),
            ]),
            const SizedBox(height: 8),
            Row(children: [
              Expanded(child: _StatCard(
                label: 'Clientes',
                icono: Icons.people_outline,
                color: AppTheme.secondaryColor,
                stream: FirebaseFirestore.instance
                    .collection('clientes').snapshots(),
                onTap: () => context.go('/clientes'),
              )),
              const SizedBox(width: 8),
              Expanded(child: _StatCard(
                label: 'Pendientes',
                icono: Icons.map_outlined,
                color: const Color(0xFF5B9CF5),
                stream: FirebaseFirestore.instance
                    .collection('reservas')
                    .where('estado', isEqualTo: 'pendiente')
                    .snapshots(),
                onTap: () => context.go('/ubicacion'),
              )),
            ]),
            const SizedBox(height: 24),
            Text('Acciones rápidas',
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 10),
            _AccionCard(
              titulo: 'Nueva reserva',
              subtitulo: 'Crear alquiler de equipos',
              icono: Icons.add_circle_outline,
              onTap: () => context.go('/reservas/nueva'),
            ),
            _AccionCard(
              titulo: 'Combo con IA',
              subtitulo: 'Kit sugerido por tipo de evento',
              icono: Icons.auto_awesome_outlined,
              onTap: () => context.go('/combos'),
            ),
            _AccionCard(
              titulo: 'Fotografiar equipo',
              subtitulo: 'Registrar estado de entrega',
              icono: Icons.camera_alt_outlined,
              onTap: () => context.go('/camara'),
            ),
            _AccionCard(
              titulo: 'Mapa de entregas',
              subtitulo: 'GPS en tiempo real',
              icono: Icons.location_on_outlined,
              onTap: () => context.go('/ubicacion'),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final IconData icono;
  final Color color;
  final Stream<QuerySnapshot> stream;
  final VoidCallback onTap;

  const _StatCard({
    required this.label, required this.icono,
    required this.color, required this.stream,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: StreamBuilder<QuerySnapshot>(
            stream: stream,
            builder: (ctx, snap) {
              final count = snap.data?.docs.length ?? 0;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(icono, color: color, size: 24),
                  const SizedBox(height: 8),
                  Text('$count',
                      style: Theme.of(ctx).textTheme
                          .headlineLarge?.copyWith(color: color)),
                  Text(label,
                      style: Theme.of(ctx).textTheme.bodySmall),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _AccionCard extends StatelessWidget {
  final String titulo, subtitulo;
  final IconData icono;
  final VoidCallback onTap;
  const _AccionCard({required this.titulo,
      required this.subtitulo, required this.icono,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(icono, color: AppTheme.primaryColor),
        title: Text(titulo,
            style: Theme.of(context).textTheme.titleMedium),
        subtitle: Text(subtitulo,
            style: Theme.of(context).textTheme.bodySmall),
        trailing: const Icon(Icons.chevron_right,
            color: AppTheme.textSecondary),
        onTap: onTap,
      ),
    );
  }
}