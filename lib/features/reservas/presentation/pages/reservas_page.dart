import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';

class ReservasPage extends StatefulWidget {
  const ReservasPage({super.key});
  @override
  State<ReservasPage> createState() => _ReservasPageState();
}

class _ReservasPageState extends State<ReservasPage> {
  String _filtro = 'todos';

  final _filtros = {
    'todos':          'Todas',
    'pendiente_pago': 'Pendiente pago',
    'confirmada':     'Confirmadas',
    'activa':         'Activas',
    'devuelta':       'Devueltas',
    'cancelada':      'Canceladas',
  };

  Future<void> _cambiarEstado(
      String id, String nuevoEstado) async {
    try {
      await FirebaseFirestore.instance
          .collection('reservas')
          .doc(id)
          .update({'estado': nuevoEstado});
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
                'Estado actualizado: $nuevoEstado'),
            backgroundColor: AppTheme.successColor,
            duration: const Duration(seconds: 2),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: $e'),
            backgroundColor: AppTheme.errorColor,
          ),
        );
      }
    }
  }

  void _mostrarAcciones(
      BuildContext context, String id, String estadoActual) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.bgCard,
      shape: const RoundedRectangleBorder(
        borderRadius:
            BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Cambiar estado de reserva',
                style:
                    Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 16),
            Wrap(spacing: 8, runSpacing: 8, children: [
              _chipEstado('Confirmar pago',
                  AppTheme.successColor, () {
                Navigator.pop(context);
                _cambiarEstado(id, 'confirmada');
              }),
              _chipEstado('Marcar activa',
                  const Color(0xFF5B9CF5), () {
                Navigator.pop(context);
                _cambiarEstado(id, 'activa');
              }),
              _chipEstado('Devuelta',
                  AppTheme.textSecondary, () {
                Navigator.pop(context);
                _cambiarEstado(id, 'devuelta');
              }),
              _chipEstado('Cancelar',
                  AppTheme.errorColor, () {
                Navigator.pop(context);
                _cambiarEstado(id, 'cancelada');
              }),
            ]),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cerrar'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _chipEstado(
      String label, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
            horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: color.withOpacity(0.15),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
              color: color.withOpacity(0.4), width: 0.5),
        ),
        child: Text(label,
            style: TextStyle(
                color: color,
                fontWeight: FontWeight.w500,
                fontSize: 13)),
      ),
    );
  }

  String _fechaCorta(dynamic iso) {
    if (iso == null) return '-';
    try {
      final d = DateTime.parse(iso.toString());
      return '${d.day}/${d.month}/${d.year}';
    } catch (_) {
      return '-';
    }
  }

  Color _colorEstado(String estado) {
    switch (estado) {
      case 'confirmada':
        return AppTheme.successColor;
      case 'activa':
        return const Color(0xFF5B9CF5);
      case 'devuelta':
        return AppTheme.textSecondary;
      case 'cancelada':
        return AppTheme.errorColor;
      default:
        return AppTheme.warningColor;
    }
  }

  String _labelEstado(String estado) {
    switch (estado) {
      case 'pendiente_pago':
        return 'PENDIENTE PAGO';
      case 'confirmada':
        return 'CONFIRMADA';
      case 'activa':
        return 'ACTIVA';
      case 'devuelta':
        return 'DEVUELTA';
      case 'cancelada':
        return 'CANCELADA';
      default:
        return estado.toUpperCase();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      appBar: AppBar(title: const Text('Reservas')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.go('/reservas/nueva'),
        backgroundColor: AppTheme.primaryColor,
        icon: const Icon(Icons.add,
            color: AppTheme.bgDark),
        label: const Text('Nueva reserva',
            style: TextStyle(
                color: AppTheme.bgDark,
                fontWeight: FontWeight.w600)),
      ),
      body: Column(children: [
        // Filtros de estado
        SizedBox(
          height: 44,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(
                horizontal: 12, vertical: 4),
            children: _filtros.entries.map((e) {
              final sel = _filtro == e.key;
              return GestureDetector(
                onTap: () =>
                    setState(() => _filtro = e.key),
                child: Container(
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 14, vertical: 4),
                  decoration: BoxDecoration(
                    color: sel
                        ? AppTheme.primaryColor
                            .withOpacity(0.2)
                        : AppTheme.bgCard,
                    borderRadius:
                        BorderRadius.circular(20),
                    border: Border.all(
                      color: sel
                          ? AppTheme.primaryColor
                          : AppTheme.borderColor,
                      width: 0.5,
                    ),
                  ),
                  child: Text(e.value,
                      style: TextStyle(
                        color: sel
                            ? AppTheme.primaryColor
                            : AppTheme.textSecondary,
                        fontSize: 12,
                      )),
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 4),

        // Lista de reservas
        Expanded(
          child: StreamBuilder<QuerySnapshot>(
            stream: _filtro == 'todos'
                ? FirebaseFirestore.instance
                    .collection('reservas')
                    .orderBy('creadoEn', descending: true)
                    .snapshots()
                : FirebaseFirestore.instance
                    .collection('reservas')
                    .where('estado', isEqualTo: _filtro)
                    .orderBy('creadoEn', descending: true)
                    .snapshots(),
            builder: (ctx, snap) {
              if (snap.connectionState ==
                  ConnectionState.waiting) {
                return const Center(
                    child: CircularProgressIndicator());
              }
              final docs = snap.data?.docs ?? [];
              if (docs.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment:
                        MainAxisAlignment.center,
                    children: [
                      const Icon(
                          Icons.calendar_month_outlined,
                          size: 64,
                          color: AppTheme.textSecondary),
                      const SizedBox(height: 12),
                      Text(
                        _filtro == 'todos'
                            ? 'Sin reservas registradas'
                            : 'Sin reservas ${_filtros[_filtro]}',
                        style: const TextStyle(
                            color:
                                AppTheme.textSecondary),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton.icon(
                        onPressed: () => context
                            .go('/reservas/nueva'),
                        icon: const Icon(Icons.add),
                        label: const Text(
                            'Nueva reserva'),
                      ),
                    ],
                  ),
                );
              }
              return ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: docs.length,
                itemBuilder: (ctx, i) {
                  final d = docs[i].data()
                      as Map<String, dynamic>;
                  final id     = docs[i].id;
                  final estado = d['estado'] ?? 'pendiente_pago';
                  final total  = d['total'];
                  final totalD = total is int
                      ? total.toDouble()
                      : total is double
                          ? total
                          : double.tryParse(
                                  '$total') ??
                              0.0;
                  final adelanto = d['adelanto50'];
                  final adelantoD = adelanto is int
                      ? adelanto.toDouble()
                      : adelanto is double
                          ? adelanto
                          : double.tryParse(
                                  '$adelanto') ??
                              0.0;
                  final color = _colorEstado(estado);

                  return Card(
                    margin: const EdgeInsets.only(
                        bottom: 10),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          // Fila superior
                          Row(
                            mainAxisAlignment:
                                MainAxisAlignment
                                    .spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  d['clienteNombre'] ??
                                      'Cliente',
                                  style: Theme.of(ctx)
                                      .textTheme
                                      .titleMedium,
                                  overflow:
                                      TextOverflow
                                          .ellipsis,
                                ),
                              ),
                              GestureDetector(
                                onTap: () =>
                                    _mostrarAcciones(
                                        context,
                                        id,
                                        estado),
                                child: Container(
                                  padding:
                                      const EdgeInsets
                                          .symmetric(
                                          horizontal: 8,
                                          vertical: 3),
                                  decoration:
                                      BoxDecoration(
                                    color: color
                                        .withOpacity(
                                            0.15),
                                    borderRadius:
                                        BorderRadius
                                            .circular(
                                                20),
                                    border: Border.all(
                                        color: color
                                            .withOpacity(
                                                0.4)),
                                  ),
                                  child: Row(children: [
                                    Text(
                                      _labelEstado(
                                          estado),
                                      style: TextStyle(
                                          color: color,
                                          fontSize: 10,
                                          fontWeight:
                                              FontWeight
                                                  .w600),
                                    ),
                                    const SizedBox(
                                        width: 4),
                                    Icon(
                                        Icons
                                            .expand_more,
                                        color: color,
                                        size: 14),
                                  ]),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),

                          // Equipo o combo
                          Text(
                            d['equipoNombre'] != null &&
                                    (d['equipoNombre']
                                            as String)
                                        .isNotEmpty
                                ? d['equipoNombre']
                                : d['comboId'] != null &&
                                        (d['comboId']
                                                as String)
                                            .isNotEmpty
                                    ? d['comboId']
                                    : 'Sin equipo',
                            style: Theme.of(ctx)
                                .textTheme.bodyMedium,
                          ),
                          const SizedBox(height: 4),

                          // Fechas y total
                          Row(
                            mainAxisAlignment:
                                MainAxisAlignment
                                    .spaceBetween,
                            children: [
                              Row(children: [
                                const Icon(
                                    Icons.calendar_today,
                                    size: 12,
                                    color: AppTheme
                                        .textSecondary),
                                const SizedBox(width: 4),
                                Text(
                                  '${_fechaCorta(d['fechaInicio'])} → ${_fechaCorta(d['fechaFin'])}',
                                  style: Theme.of(ctx)
                                      .textTheme.bodySmall,
                                ),
                              ]),
                              Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment
                                        .end,
                                children: [
                                  Text(
                                    'S/.${totalD.toStringAsFixed(0)}',
                                    style: const TextStyle(
                                      color: AppTheme
                                          .primaryColor,
                                      fontWeight:
                                          FontWeight.w600,
                                      fontSize: 15,
                                    ),
                                  ),
                                  if (adelantoD > 0)
                                    Text(
                                      'Adelanto 50%: S/.${adelantoD.toStringAsFixed(0)}',
                                      style: const TextStyle(
                                        color: AppTheme
                                            .textSecondary,
                                        fontSize: 10,
                                      ),
                                    ),
                                ],
                              ),
                            ],
                          ),

                          // Nota si existe
                          if (d['nota'] != null &&
                              (d['nota'] as String)
                                  .isNotEmpty) ...[
                            const SizedBox(height: 6),
                            Row(children: [
                              const Icon(Icons.notes,
                                  size: 12,
                                  color: AppTheme
                                      .textSecondary),
                              const SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  d['nota'],
                                  style: Theme.of(ctx)
                                      .textTheme.bodySmall,
                                  maxLines: 2,
                                  overflow:
                                      TextOverflow
                                          .ellipsis,
                                ),
                              ),
                            ]),
                          ],

                          // Teléfono del cliente
                          if (d['clienteTel'] != null &&
                              (d['clienteTel'] as String)
                                  .isNotEmpty) ...[
                            const SizedBox(height: 4),
                            Row(children: [
                              const Icon(
                                  Icons.phone_outlined,
                                  size: 12,
                                  color: AppTheme
                                      .textSecondary),
                              const SizedBox(width: 4),
                              Text(
                                d['clienteTel'],
                                style: Theme.of(ctx)
                                    .textTheme.bodySmall,
                              ),
                            ]),
                          ],
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ]),
    );
  }
}