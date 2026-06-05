import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      body: SafeArea(
        child: Column(
          children: [
            // ── TOP BAR ──────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  Image.asset(
                    'assets/logo/aeess.jpg', height: 48),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        Text('AeeS Acústico',
                            style: Theme.of(context)
                                .textTheme.titleMedium
                                ?.copyWith(
                                    color: AppTheme.primaryColor)),
                        Text('Rental de equipos audiovisuales',
                            style: Theme.of(context)
                                .textTheme.bodySmall),
                      ],
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () => context.go('/login'),
                    style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 8)),
                    child: const Text('Ingresar'),
                  ),
                ],
              ),
            ),

            // ── ACCESO LIBRE BADGE ────────────────────────────
            Container(
              width: double.infinity,
              color: AppTheme.successColor.withOpacity(0.1),
              padding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 8),
              child: Row(children: [
                const Icon(Icons.visibility_outlined,
                    color: AppTheme.successColor, size: 16),
                const SizedBox(width: 8),
                Text(
                  'Acceso libre — consulta equipos y cotiza sin cuenta',
                  style: Theme.of(context).textTheme.bodySmall
                      ?.copyWith(color: AppTheme.successColor),
                ),
              ]),
            ),

            // ── HERO ─────────────────────────────────────────
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppTheme.bgCard,
                border: Border(
                    bottom: BorderSide(
                        color: AppTheme.borderColor,
                        width: 0.5)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Equipos pro para',
                      style: Theme.of(context)
                          .textTheme.headlineMedium),
                  Text('cada evento',
                      style: Theme.of(context)
                          .textTheme.headlineMedium
                          ?.copyWith(
                              color: AppTheme.primaryColor)),
                  const SizedBox(height: 4),
                  Text(
                    'Alquiler · Instalación · Asesoría técnica',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 16),
                  Row(children: [
                    ElevatedButton.icon(
                      onPressed: () => context.go('/combos'),
                      icon: const Icon(Icons.auto_awesome,
                          size: 16),
                      label: const Text('Ver combos'),
                    ),
                    const SizedBox(width: 10),
                    OutlinedButton.icon(
                      onPressed: () => context.go('/equipos'),
                      icon: const Icon(Icons.inventory_2_outlined,
                          size: 16),
                      label: const Text('Inventario'),
                    ),
                  ]),
                ],
              ),
            ),

            // ── OFERTAS ───────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 12),
              child: Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                children: [
                  Text('Ofertas disponibles',
                      style: Theme.of(context)
                          .textTheme.titleMedium),
                  TextButton(
                    onPressed: () => context.go('/equipos'),
                    child: const Text('Ver todos →'),
                  ),
                ],
              ),
            ),

            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(
                    horizontal: 16),
                children: const [
                  _OfertaCard(
                    nombre: 'Kit Shure SM58 + pie',
                    categoria: 'Microfonía',
                    precio: 35,
                    precioAnterior: 50,
                    disponibles: 3,
                    icono: Icons.mic,
                    badge: '-30%',
                    badgeColor: Colors.red,
                  ),
                  _OfertaCard(
                    nombre: 'Line Array 2x500W',
                    categoria: 'Amplificación',
                    precio: 180,
                    disponibles: 1,
                    icono: Icons.speaker,
                    badge: 'Poco stock',
                    badgeColor: Colors.orange,
                  ),
                  _OfertaCard(
                    nombre: 'PAR LED RGBW x8',
                    categoria: 'Iluminación',
                    precio: 90,
                    disponibles: 5,
                    icono: Icons.light_mode,
                    badge: 'Nuevo',
                    badgeColor: Colors.green,
                  ),
                  _OfertaCard(
                    nombre: 'Proyector 5000 lm',
                    categoria: 'Video',
                    precio: 120,
                    disponibles: 0,
                    icono: Icons.tv,
                    badge: 'Libre 27 may',
                    badgeColor: Colors.grey,
                  ),
                  _OfertaCard(
                    nombre: 'Mezcladora Allen & Heath 16ch',
                    categoria: 'Audio',
                    precio: 95,
                    disponibles: 2,
                    icono: Icons.tune,
                    badge: 'Disponible',
                    badgeColor: Colors.green,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OfertaCard extends StatelessWidget {
  final String   nombre, categoria, badge;
  final double   precio;
  final double?  precioAnterior;
  final int      disponibles;
  final IconData icono;
  final Color    badgeColor;

  const _OfertaCard({
    required this.nombre,
    required this.categoria,
    required this.precio,
    this.precioAnterior,
    required this.disponibles,
    required this.icono,
    required this.badge,
    required this.badgeColor,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(children: [
          Container(
            width: 44, height: 44,
            decoration: BoxDecoration(
              color: AppTheme.bgSurface,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icono, color: AppTheme.primaryColor),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(nombre,
                    style: Theme.of(context)
                        .textTheme.titleMedium),
                Text(categoria,
                    style: Theme.of(context)
                        .textTheme.bodySmall),
                const SizedBox(height: 2),
                Row(children: [
                  Text(
                    'S/.${precio.toStringAsFixed(0)}/día',
                    style: const TextStyle(
                      color: AppTheme.primaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (precioAnterior != null) ...[
                    const SizedBox(width: 6),
                    Text(
                      'S/.${precioAnterior!.toStringAsFixed(0)}',
                      style: Theme.of(context)
                          .textTheme.bodySmall
                          ?.copyWith(
                              decoration:
                                  TextDecoration.lineThrough),
                    ),
                  ],
                ]),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: badgeColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                      color: badgeColor.withOpacity(0.4)),
                ),
                child: Text(badge,
                    style: TextStyle(
                        color: badgeColor,
                        fontSize: 10,
                        fontWeight: FontWeight.w600)),
              ),
              const SizedBox(height: 6),
              Row(children: [
                CircleAvatar(
                  radius: 4,
                  backgroundColor: disponibles > 0
                      ? AppTheme.successColor
                      : AppTheme.errorColor,
                ),
                const SizedBox(width: 4),
                Text(
                  disponibles > 0
                      ? '$disponibles disp.'
                      : 'No disp.',
                  style: TextStyle(
                    color: disponibles > 0
                        ? AppTheme.successColor
                        : AppTheme.errorColor,
                    fontSize: 10,
                  ),
                ),
              ]),
            ],
          ),
        ]),
      ),
    );
  }
}