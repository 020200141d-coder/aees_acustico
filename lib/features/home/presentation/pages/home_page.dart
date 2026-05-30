import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      appBar: AppBar(
        title: Text('AeeS Acústico',
            style: Theme.of(context)
                .textTheme
                .titleLarge
                ?.copyWith(color: AppTheme.primaryColor)),
        actions: [
          IconButton(
              icon: const Icon(Icons.notifications_outlined),
              onPressed: () {}),
          IconButton(
              icon: const Icon(Icons.person_outline),
              onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Resumen de hoy',
                style:
                    Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 10),
            Row(children: [
              Expanded(child: _StatCard(
                label: 'Equipos', valor: '24',
                icono: Icons.inventory_2_outlined,
                color: AppTheme.primaryColor,
                onTap: () => context.go('/equipos'),
              )),
              const SizedBox(width: 8),
              Expanded(child: _StatCard(
                label: 'Reservas', valor: '3',
                icono: Icons.calendar_today_outlined,
                color: AppTheme.successColor,
                onTap: () => context.go('/reservas'),
              )),
            ]),
            const SizedBox(height: 8),
            Row(children: [
              Expanded(child: _StatCard(
                label: 'Clientes', valor: '18',
                icono: Icons.people_outline,
                color: AppTheme.secondaryColor,
                onTap: () => context.go('/clientes'),
              )),
              const SizedBox(width: 8),
              Expanded(child: _StatCard(
                label: 'Entregas', valor: '2',
                icono: Icons.map_outlined,
                color: const Color(0xFF5B9CF5),
                onTap: () => context.go('/ubicacion'),
              )),
            ]),
            const SizedBox(height: 20),
            Text('Acciones rápidas',
                style:
                    Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 10),
            _AccionCard(
              titulo: 'Nueva reserva',
              subtitulo: 'Crear alquiler de equipos',
              icono: Icons.add_circle_outline,
              onTap: () => context.go('/reservas/nueva'),
            ),
            _AccionCard(
              titulo: 'Combo con IA',
              subtitulo: 'Kit por tipo de evento',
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
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        onTap: (i) {
          const rutas = [
            '/home', '/equipos', '/reservas',
            '/ubicacion', '/login'
          ];
          context.go(rutas[i]);
        },
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              label: 'Inicio'),
          BottomNavigationBarItem(
              icon: Icon(Icons.inventory_2_outlined),
              label: 'Equipos'),
          BottomNavigationBarItem(
              icon: Icon(Icons.calendar_month_outlined),
              label: 'Reservas'),
          BottomNavigationBarItem(
              icon: Icon(Icons.map_outlined),
              label: 'Mapa'),
          BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              label: 'Cuenta'),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label, valor;
  final IconData icono;
  final Color color;
  final VoidCallback onTap;
  const _StatCard({required this.label, required this.valor,
      required this.icono, required this.color,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icono, color: color, size: 24),
              const SizedBox(height: 8),
              Text(valor,
                  style: Theme.of(context)
                      .textTheme
                      .headlineLarge
                      ?.copyWith(color: color)),
              Text(label,
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall),
            ],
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
            style:
                Theme.of(context).textTheme.titleMedium),
        subtitle: Text(subtitulo,
            style: Theme.of(context).textTheme.bodySmall),
        trailing: const Icon(Icons.chevron_right,
            color: AppTheme.textSecondary),
        onTap: onTap,
      ),
    );
  }
}