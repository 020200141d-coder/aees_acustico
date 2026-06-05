import 'package:cloud_firestore/cloud_firestore.dart';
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
        label: const Text('Nueva reserva',
            style: TextStyle(
                color: AppTheme.bgDark,
                fontWeight: FontWeight.w600)),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('reservas')
            .orderBy('creadoEn', descending: true)
            .snapshots(),
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          final docs = snap.data?.docs ?? [];
          if (docs.isEmpty) {
            return Center(child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.calendar_month_outlined,
                    size: 64, color: AppTheme.textSecondary),
                const SizedBox(height: 12),
                const Text('Sin reservas registradas',
                    style: TextStyle(
                        color: AppTheme.textSecondary)),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: () => context.go('/reservas/nueva'),
                  icon: const Icon(Icons.add),
                  label: const Text('Nueva reserva'),
                ),
              ],
            ));
          }
          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: docs.length,
            itemBuilder: (ctx, i) {
              final d = docs[i].data() as Map<String, dynamic>;
              final id     = docs[i].id;
              final estado = d['estado'] ?? 'pendiente';
              final total  = d['total'];
              final totalD = total is int
                  ? total.toDouble()
                  : total is double
                      ? total
                      : double.tryParse('$total') ?? 0.0;

              Color estadoColor;
              switch (estado) {
                case 'confirmada': estadoColor = AppTheme.successColor; break;
                case 'activa':     estadoColor = const Color(0xFF5B9CF5); break;
                case 'devuelta':   estadoColor = AppTheme.textSecondary; break;
                case 'cancelada':  estadoColor = AppTheme.errorColor; break;
                default:           estadoColor = AppTheme.warningColor;
              }

              return Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              d['clienteNombre'] ?? 'Cliente',
                              style: Theme.of(ctx)
                                  .textTheme.titleMedium,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: estadoColor.withOpacity(0.15),
                              borderRadius:
                                  BorderRadius.circular(20),
                              border: Border.all(
                                  color: estadoColor.withOpacity(0.4)),
                            ),
                            child: Text(
                              estado.toUpperCase(),
                              style: TextStyle(
                                  color: estadoColor,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        d['equipoNombre'] != null &&
                                d['equipoNombre'].isNotEmpty
                            ? d['equipoNombre']
                            : d['comboId'] != null &&
                                    d['comboId'].isNotEmpty
                                ? 'Combo: ${d['comboId']}'
                                : 'Sin equipo',
                        style: Theme.of(ctx).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 4),
                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                        children: [
                          Row(children: [
                            const Icon(Icons.calendar_today,
                                size: 12,
                                color: AppTheme.textSecondary),
                            const SizedBox(width: 4),
                            Text(
                              '${_fecha(d['fechaInicio'])} → ${_fecha(d['fechaFin'])}',
                              style: Theme.of(ctx)
                                  .textTheme.bodySmall,
                            ),
                          ]),
                          Text(
                            'S/.${totalD.toStringAsFixed(0)}',
                            style: const TextStyle(
                              color: AppTheme.primaryColor,
                              fontWeight: FontWeight.w600,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      // Botones de estado
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(children: [
                          _BtnEstado('Confirmar',
                              AppTheme.successColor,
                              () => _cambiarEstado(id, 'confirmada')),
                          const SizedBox(width: 6),
                          _BtnEstado('Activa',
                              const Color(0xFF5B9CF5),
                              () => _cambiarEstado(id, 'activa')),
                          const SizedBox(width: 6),
                          _BtnEstado('Devuelta',
                              AppTheme.textSecondary,
                              () => _cambiarEstado(id, 'devuelta')),
                          const SizedBox(width: 6),
                          _BtnEstado('Cancelar',
                              AppTheme.errorColor,
                              () => _cambiarEstado(id, 'cancelada')),
                        ]),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  String _fecha(dynamic iso) {
    if (iso == null) return '-';
    try {
      final d = DateTime.parse(iso.toString());
      return '${d.day}/${d.month}/${d.year}';
    } catch (_) { return '-'; }
  }

  Future<void> _cambiarEstado(String id, String estado) async {
    await FirebaseFirestore.instance
        .collection('reservas')
        .doc(id)
        .update({'estado': estado});
  }
}

class _BtnEstado extends StatelessWidget {
  final String label;
  final Color  color;
  final VoidCallback onTap;
  const _BtnEstado(this.label, this.color, this.onTap);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
            horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: color.withOpacity(0.15),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
              color: color.withOpacity(0.4), width: 0.5),
        ),
        child: Text(label,
            style: TextStyle(
                color: color,
                fontSize: 11,
                fontWeight: FontWeight.w500)),
      ),
    );
  }
}