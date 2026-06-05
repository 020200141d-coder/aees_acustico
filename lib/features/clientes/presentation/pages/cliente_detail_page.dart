import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';

class ClienteDetailPage extends StatelessWidget {
  final String clienteId;
  const ClienteDetailPage({super.key, required this.clienteId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      appBar: AppBar(
        title: const Text('Detalle cliente'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => context.canPop()
              ? context.pop()
              : context.go('/clientes'),
        ),
      ),
      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection('clientes')
            .doc(clienteId)
            .snapshots(),
        builder: (context, snapCliente) {
          if (snapCliente.connectionState ==
              ConnectionState.waiting) {
            return const Center(
                child: CircularProgressIndicator());
          }
          if (!snapCliente.hasData ||
              !snapCliente.data!.exists) {
            return const Center(
                child: Text('Cliente no encontrado'));
          }

          final data =
              snapCliente.data!.data() as Map<String, dynamic>;

          return SingleChildScrollView(
            child: Column(
              children: [
                // Perfil del cliente
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  color: AppTheme.bgCard,
                  child: Column(children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundColor:
                          AppTheme.primaryColor.withOpacity(0.2),
                      child: Text(
                        (data['nombre'] ?? 'C')[0].toUpperCase(),
                        style: const TextStyle(
                            color: AppTheme.primaryColor,
                            fontSize: 32,
                            fontWeight: FontWeight.w600),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(data['nombre'] ?? '',
                        style: Theme.of(context)
                            .textTheme.headlineMedium),
                    if (data['email'] != null &&
                        data['email'].isNotEmpty)
                      Text(data['email'],
                          style: Theme.of(context)
                              .textTheme.bodySmall),
                  ]),
                ),

                // Datos de contacto
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Card(
                    child: Column(children: [
                      ListTile(
                        leading: const Icon(Icons.phone_outlined,
                            color: AppTheme.primaryColor),
                        title: Text(data['telefono'] ?? ''),
                        subtitle: const Text('Teléfono'),
                      ),
                      if (data['dni'] != null &&
                          data['dni'].isNotEmpty)
                        ListTile(
                          leading: const Icon(Icons.badge_outlined,
                              color: AppTheme.primaryColor),
                          title: Text(data['dni']),
                          subtitle: const Text('DNI'),
                        ),
                      ListTile(
                        leading: const Icon(
                            Icons.calendar_today_outlined,
                            color: AppTheme.primaryColor),
                        title: Text(data['creadoEn'] != null
                            ? data['creadoEn']
                                .toString()
                                .substring(0, 10)
                            : ''),
                        subtitle: const Text('Cliente desde'),
                      ),
                    ]),
                  ),
                ),

                // Historial de reservas
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Historial de reservas',
                          style: Theme.of(context)
                              .textTheme.titleMedium),
                      const SizedBox(height: 10),
                      StreamBuilder<QuerySnapshot>(
                        stream: FirebaseFirestore.instance
                            .collection('reservas')
                            .where('clienteNombre',
                                isEqualTo: data['nombre'])
                            .orderBy('creadoEn',
                                descending: true)
                            .snapshots(),
                        builder: (ctx, snapReservas) {
                          if (snapReservas.connectionState ==
                              ConnectionState.waiting) {
                            return const Center(
                                child:
                                    CircularProgressIndicator());
                          }
                          final reservas =
                              snapReservas.data?.docs ?? [];
                          if (reservas.isEmpty) {
                            return Card(
                              child: Padding(
                                padding:
                                    const EdgeInsets.all(16),
                                child: Center(
                                  child: Text(
                                    'Sin reservas registradas',
                                    style: Theme.of(ctx)
                                        .textTheme.bodySmall,
                                  ),
                                ),
                              ),
                            );
                          }
                          return Column(
                            children: reservas.map((r) {
                              final rd = r.data()
                                  as Map<String, dynamic>;
                              final estado = rd['estado'] ?? '';
                              Color estadoColor;
                              switch (estado) {
                                case 'confirmada':
                                  estadoColor =
                                      AppTheme.successColor;
                                  break;
                                case 'activa':
                                  estadoColor =
                                      const Color(0xFF5B9CF5);
                                  break;
                                case 'devuelta':
                                  estadoColor =
                                      AppTheme.textSecondary;
                                  break;
                                default:
                                  estadoColor =
                                      AppTheme.warningColor;
                              }
                              return Card(
                                margin: const EdgeInsets.only(
                                    bottom: 8),
                                child: Padding(
                                  padding:
                                      const EdgeInsets.all(12),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment
                                            .start,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment
                                                .spaceBetween,
                                        children: [
                                          Expanded(
                                            child: Text(
                                              rd['equipoNombre'] ??
                                                  'Equipo',
                                              style: Theme.of(
                                                      ctx)
                                                  .textTheme
                                                  .titleMedium,
                                              overflow:
                                                  TextOverflow
                                                      .ellipsis,
                                            ),
                                          ),
                                          Container(
                                            padding:
                                                const EdgeInsets
                                                    .symmetric(
                                                    horizontal: 8,
                                                    vertical: 3),
                                            decoration:
                                                BoxDecoration(
                                              color: estadoColor
                                                  .withOpacity(
                                                      0.15),
                                              borderRadius:
                                                  BorderRadius
                                                      .circular(
                                                          20),
                                            ),
                                            child: Text(
                                              estado.toUpperCase(),
                                              style: TextStyle(
                                                color:
                                                    estadoColor,
                                                fontSize: 10,
                                                fontWeight:
                                                    FontWeight
                                                        .w600,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 4),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment
                                                .spaceBetween,
                                        children: [
                                          Text(
                                            '${rd['fechaInicio']?.toString().substring(0, 10) ?? ''} → ${rd['fechaFin']?.toString().substring(0, 10) ?? ''}',
                                            style: Theme.of(ctx)
                                                .textTheme
                                                .bodySmall,
                                          ),
                                          Text(
                                            'S/.${(rd['total'] ?? 0).toStringAsFixed(0)}',
                                            style:
                                                const TextStyle(
                                              color: AppTheme
                                                  .primaryColor,
                                              fontWeight:
                                                  FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }).toList(),
                          );
                        },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Botón nueva reserva para este cliente
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () =>
                          context.go('/reservas/nueva'),
                      icon: const Icon(Icons.add_circle_outline),
                      label: const Text(
                          'Nueva reserva para este cliente'),
                    ),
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