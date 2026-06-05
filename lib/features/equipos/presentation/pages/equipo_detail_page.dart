import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';

class EquipoDetailPage extends StatelessWidget {
  final String equipoId;
  const EquipoDetailPage({super.key, required this.equipoId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      appBar: AppBar(
        title: const Text('Detalle del equipo'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => context.canPop()
              ? context.pop()
              : context.go('/equipos'),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.camera_alt_outlined),
            onPressed: () => context.go(
                '/camara?equipoId=$equipoId&tipo=catalogo'),
          ),
        ],
      ),
      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection('equipos')
            .doc(equipoId)
            .snapshots(),
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return const Center(
                child: CircularProgressIndicator());
          }
          if (!snap.hasData || !snap.data!.exists) {
            return const Center(
                child: Text('Equipo no encontrado'));
          }

          final d = snap.data!.data() as Map<String, dynamic>;
          final disponibles = d['cantidadDisponible'] ?? 0;
          final total       = d['cantidadTotal'] ?? 0;
          final estaDisp    = disponibles > 0;

          return SingleChildScrollView(
            child: Column(
              children: [
                // Foto o placeholder
                Container(
                  width: double.infinity,
                  height: 200,
                  color: AppTheme.bgCard,
                  child: d['fotoUrl'] != null &&
                          d['fotoUrl'].isNotEmpty
                      ? Image.network(d['fotoUrl'],
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) =>
                              const Icon(Icons.image_outlined,
                                  size: 64,
                                  color: AppTheme.textSecondary))
                      : Column(
                          mainAxisAlignment:
                              MainAxisAlignment.center,
                          children: [
                            const Icon(
                                Icons.inventory_2_outlined,
                                size: 64,
                                color: AppTheme.textSecondary),
                            const SizedBox(height: 8),
                            TextButton.icon(
                              onPressed: () => context.go(
                                  '/camara?equipoId=$equipoId&tipo=catalogo'),
                              icon: const Icon(
                                  Icons.camera_alt_outlined),
                              label:
                                  const Text('Agregar foto'),
                            ),
                          ],
                        ),
                ),

                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      // Nombre y estado
                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(d['nombre'] ?? '',
                                style: Theme.of(context)
                                    .textTheme.headlineMedium),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: estaDisp
                                  ? AppTheme.successColor
                                      .withOpacity(0.15)
                                  : AppTheme.errorColor
                                      .withOpacity(0.15),
                              borderRadius:
                                  BorderRadius.circular(20),
                              border: Border.all(
                                color: estaDisp
                                    ? AppTheme.successColor
                                        .withOpacity(0.4)
                                    : AppTheme.errorColor
                                        .withOpacity(0.4),
                              ),
                            ),
                            child: Text(
                              estaDisp
                                  ? 'Disponible'
                                  : 'No disponible',
                              style: TextStyle(
                                color: estaDisp
                                    ? AppTheme.successColor
                                    : AppTheme.errorColor,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),

                      // Precio
                      Text(
                        'S/.${(d['precioPorDia'] ?? 0).toStringAsFixed(0)}/día',
                        style: const TextStyle(
                          color: AppTheme.primaryColor,
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Info
                      Card(
                        child: Column(children: [
                          _InfoRow(
                            label: 'Categoría',
                            valor: d['categoria'] ?? '',
                            icono: Icons.category_outlined),
                          _InfoRow(
                            label: 'Disponibles',
                            valor: '$disponibles de $total',
                            icono: Icons.inventory_2_outlined),
                          if (d['marca'] != null &&
                              d['marca'].isNotEmpty)
                            _InfoRow(
                              label: 'Marca',
                              valor: d['marca'],
                              icono: Icons.branding_watermark_outlined),
                          if (d['modelo'] != null &&
                              d['modelo'].isNotEmpty)
                            _InfoRow(
                              label: 'Modelo',
                              valor: d['modelo'],
                              icono: Icons.info_outline),
                          if (d['potenciaWatts'] != null)
                            _InfoRow(
                              label: 'Potencia',
                              valor:
                                  '${d['potenciaWatts']}W',
                              icono: Icons.bolt),
                          if (d['fechaLibreDesde'] != null &&
                              d['fechaLibreDesde']
                                  .isNotEmpty)
                            _InfoRow(
                              label: 'Libre desde',
                              valor: d['fechaLibreDesde']
                                  .toString()
                                  .substring(0, 10),
                              icono: Icons.event_available),
                        ]),
                      ),
                      const SizedBox(height: 20),

                      // Botones de acción
                      Row(children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: estaDisp
                                ? () => context.go(
                                    '/reservas/nueva?equipoId=$equipoId')
                                : null,
                            icon: const Icon(
                                Icons.calendar_today),
                            label: const Text('Reservar'),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () => context.go(
                                '/camara?equipoId=$equipoId&tipo=estado_inicial'),
                            icon: const Icon(
                                Icons.camera_alt_outlined),
                            label: const Text('Fotografiar'),
                          ),
                        ),
                      ]),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label, valor;
  final IconData icono;
  const _InfoRow({required this.label,
      required this.valor, required this.icono});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icono, color: AppTheme.primaryColor,
          size: 20),
      title: Text(label,
          style: Theme.of(context).textTheme.bodySmall),
      trailing: Text(valor,
          style: Theme.of(context).textTheme.titleMedium),
    );
  }
}