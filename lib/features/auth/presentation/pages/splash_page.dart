import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';

class SplashPage extends ConsumerWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('AeeS',
                          style: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(
                                  color: AppTheme.primaryColor)),
                      Text('ACÚSTICO',
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(letterSpacing: 2)),
                    ],
                  ),
                  const Spacer(),
                  OutlinedButton.icon(
                    onPressed: () => context.go('/login'),
                    icon: const Icon(Icons.person_outline,
                        size: 16),
                    label: const Text('Ingresar'),
                  ),
                ],
              ),
            ),
            Container(
              width: double.infinity,
              color: AppTheme.bgCard,
              padding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 3),
                    decoration: BoxDecoration(
                      color: AppTheme.successColor
                          .withOpacity(0.15),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                          color: AppTheme.successColor
                              .withOpacity(0.4)),
                    ),
                    child: Text('Acceso libre',
                        style: Theme.of(context)
                            .textTheme
                            .bodySmall
                            ?.copyWith(
                                color: AppTheme.successColor)),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Consulta equipos sin cuenta',
                      style:
                          Theme.of(context).textTheme.bodySmall,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              color: AppTheme.bgCard,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Equipos pro para',
                      style: Theme.of(context)
                          .textTheme
                          .headlineMedium),
                  Text('cada evento',
                      style: Theme.of(context)
                          .textTheme
                          .headlineMedium
                          ?.copyWith(
                              color: AppTheme.primaryColor)),
                  const SizedBox(height: 4),
                  Text('Alquiler · Instalación · Asesoría',
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      ElevatedButton.icon(
                        onPressed: () =>
                            context.go('/combos'),
                        icon: const Icon(
                            Icons.auto_awesome_outlined,
                            size: 16),
                        label: const Text('Ver combos'),
                      ),
                      const SizedBox(width: 10),
                      OutlinedButton.icon(
                        onPressed: () =>
                            context.go('/equipos'),
                        icon: const Icon(
                            Icons.inventory_2_outlined,
                            size: 16),
                        label: const Text('Inventario'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                children: [
                  Text('Ofertas disponibles',
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium),
                  TextButton(
                    onPressed: () =>
                        context.go('/equipos'),
                    child: const Text('Ver todas'),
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
                    descuento: '-30%',
                  ),
                  _OfertaCard(
                    nombre: 'Line Array 2x500W',
                    categoria: 'Amplificación',
                    precio: 180,
                    disponibles: 1,
                    icono: Icons.speaker,
                    descuento: 'Poco stock',
                  ),
                  _OfertaCard(
                    nombre: 'PAR LED RGBW x8',
                    categoria: 'Iluminación',
                    precio: 90,
                    disponibles: 5,
                    icono: Icons.light_mode,
                    descuento: 'Nuevo',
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
  final String nombre, categoria, descuento;
  final double precio;
  final double? precioAnterior;
  final int disponibles;
  final IconData icono;

  const _OfertaCard({
    required this.nombre,
    required this.categoria,
    required this.precio,
    this.precioAnterior,
    required this.disponibles,
    required this.icono,
    required this.descuento,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Container(
              width: 44, height: 44,
              decoration: BoxDecoration(
                color: AppTheme.bgSurface,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icono,
                  color: AppTheme.primaryColor),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(nombre,
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium),
                  Text(categoria,
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall),
                  Row(children: [
                    Text(
                        'S/.${precio.toStringAsFixed(0)}/día',
                        style: const TextStyle(
                            color: AppTheme.primaryColor,
                            fontWeight:
                                FontWeight.w600)),
                    if (precioAnterior != null) ...[
                      const SizedBox(width: 6),
                      Text(
                          'S/.${precioAnterior!.toStringAsFixed(0)}',
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(
                                  decoration:
                                      TextDecoration
                                          .lineThrough)),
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
                    color: AppTheme.errorColor
                        .withOpacity(0.2),
                    borderRadius:
                        BorderRadius.circular(20),
                  ),
                  child: Text(descuento,
                      style: const TextStyle(
                          color: AppTheme.errorColor,
                          fontSize: 10,
                          fontWeight: FontWeight.w600)),
                ),
                const SizedBox(height: 6),
                Row(children: [
                  CircleAvatar(
                      radius: 4,
                      backgroundColor:
                          AppTheme.successColor),
                  const SizedBox(width: 4),
                  Text('$disponibles disp.',
                      style: const TextStyle(
                          color: AppTheme.successColor,
                          fontSize: 10)),
                ]),
              ],
            ),
          ],
        ),
      ),
    );
  }
}