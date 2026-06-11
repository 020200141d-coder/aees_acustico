// ============================================================================
//  admin_dashboard_page.dart
//
//  DASHBOARD DEL ADMINISTRADOR — centro de control total del negocio.
//
//  Organizado en 4 tabs con TabBar (no NavigationBar, que ya existe en _Shell):
//
//   Tab 1 - Resumen:
//     · 4 tarjetas con conteos en tiempo real (StreamBuilder por cada una)
//     · 6 acciones rápidas (accesos directos)
//     · Lista de reservas con pago pendiente
//     · Botón para cargar datos de demostración (SeedDataService)
//
//   Tab 2 - Reservas:
//     · Chips para filtrar por estado (pendiente_pago, confirmada, activa, etc.)
//     · Cards con detalle de cada reserva + botones de acción
//     · Desde cada card: generar PDF, abrir WhatsApp, confirmar reserva
//
//   Tab 3 - Analytics:
//     · Gráfica de barras (fl_chart) por categoría de equipo
//     · Ingresos totales calculados desde reservas en Firestore
//     · Top equipos más rentados
//
//   Tab 4 - Config:
//     · Perfil del usuario actual
//     · Accesos directos a otras secciones
//     · Botón de cierre de sesión
//
//  SingleTickerProviderStateMixin: necesario para que TabController
//  tenga acceso al ticker de animación del framework.
// ============================================================================

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/whatsapp_service.dart';
import '../../../../features/seed/seed_data_service.dart';
import '../../../../features/seed/seed_users_service.dart';
import '../../../../features/pdf/services/cotizacion_pdf_service.dart';

class AdminDashboardPage extends StatefulWidget {
  const AdminDashboardPage({super.key});

  @override
  State<AdminDashboardPage> createState() => _AdminDashboardPageState();
}

class _AdminDashboardPageState extends State<AdminDashboardPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabs;
  bool _seedLoading  = false;
  bool _usersLoading = false;

  @override
  void initState() {
    super.initState();
    _tabs = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabs.dispose();
    super.dispose();
  }

  Future<void> _cargarSeed() async {
    setState(() => _seedLoading = true);
    try {
      final msg = await SeedDataService.cargarInventario();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(msg),
            backgroundColor: AppTheme.successColor,
            duration: const Duration(seconds: 4),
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
    } finally {
      if (mounted) setState(() => _seedLoading = false);
    }
  }

  // Crea jefe@aees.pe y cliente@aees.pe — el SDK cierra la sesión del admin
  // durante el proceso, por eso mostramos el diálogo con las credenciales
  // y pedimos al admin que vuelva a iniciar sesión.
  Future<void> _crearUsuarios() async {
    setState(() => _usersLoading = true);
    try {
      final lista = await SeedUsersService.crearUsuarios();
      if (!mounted) return;
      await showDialog(
        context: context,
        barrierDismissible: false,
        builder: (ctx) => AlertDialog(
          backgroundColor: AppTheme.bgCard,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: const Text('Usuarios demo creados'),
          content: Column(mainAxisSize: MainAxisSize.min, children: [
            ...lista.map((u) => Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppTheme.bgDark,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppTheme.borderColor),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [
                        Text(u.rol == 'jefe_operaciones'
                            ? '⚙️ Jefe de Operaciones'
                            : '👤 Cliente',
                            style: const TextStyle(
                                color: AppTheme.primaryColor,
                                fontWeight: FontWeight.w700,
                                fontSize: 12)),
                        const Spacer(),
                        if (u.yaExistia)
                          const Text('ya existía',
                              style: TextStyle(
                                  color: AppTheme.textSecondary,
                                  fontSize: 10)),
                      ]),
                      const SizedBox(height: 4),
                      Text(u.email,
                          style: const TextStyle(
                              color: AppTheme.textPrimary, fontSize: 13)),
                      Text(u.pass,
                          style: const TextStyle(
                              color: AppTheme.textSecondary, fontSize: 12)),
                    ],
                  ),
                )),
            const SizedBox(height: 8),
            const Text(
              '⚠️ Tu sesión se cerró. Vuelve a iniciar sesión como admin.',
              style: TextStyle(
                  color: AppTheme.warningColor,
                  fontSize: 12),
              textAlign: TextAlign.center,
            ),
          ]),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Entendido, volver a login'),
            ),
          ],
        ),
      );
      // Después del diálogo, la sesión ya está cerrada (GoRouter redirige)
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text('Error: $e'),
          backgroundColor: AppTheme.errorColor,
        ));
      }
    } finally {
      if (mounted) setState(() => _usersLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      appBar: AppBar(
        title: Row(children: [
          Image.asset('assets/logo/aeess.jpg', height: 32),
          const SizedBox(width: 8),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('AeeS Acústico',
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(color: AppTheme.primaryColor)),
            Row(children: [
              Container(
                width: 7,
                height: 7,
                decoration: const BoxDecoration(
                    color: AppTheme.successColor,
                    shape: BoxShape.circle),
              ),
              const SizedBox(width: 4),
              Text('Administrador',
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(color: AppTheme.successColor)),
            ]),
          ]),
        ]),
        actions: [
          IconButton(
            icon: const Icon(Icons.inventory_2_outlined),
            tooltip: 'Inventario',
            onPressed: () => context.go('/inventario'),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Cerrar sesión',
            onPressed: () async => await FirebaseAuth.instance.signOut(),
          ),
        ],
        bottom: TabBar(
          controller: _tabs,
          labelColor: AppTheme.primaryColor,
          unselectedLabelColor: AppTheme.textSecondary,
          indicatorColor: AppTheme.primaryColor,
          tabs: const [
            Tab(icon: Icon(Icons.dashboard_outlined, size: 18), text: 'Resumen'),
            Tab(icon: Icon(Icons.calendar_month_outlined, size: 18), text: 'Reservas'),
            Tab(icon: Icon(Icons.bar_chart_outlined, size: 18), text: 'Analytics'),
            Tab(icon: Icon(Icons.settings_outlined, size: 18), text: 'Config'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabs,
        children: [
          _TabResumen(onSeed: _cargarSeed, seedLoading: _seedLoading),
          const _TabReservas(),
          const _TabAnalytics(),
          _TabConfig(
            user: user,
            onCrearUsuarios: _crearUsuarios,
            usersLoading: _usersLoading,
          ),
        ],
      ),
    );
  }
}

// ──────────────────────────────────────────────────────────────
//  TAB 1: RESUMEN
// ──────────────────────────────────────────────────────────────
class _TabResumen extends StatelessWidget {
  final VoidCallback onSeed;
  final bool seedLoading;
  const _TabResumen({required this.onSeed, required this.seedLoading});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        // Stats
        _SectionTitle('Estadísticas en tiempo real'),
        const SizedBox(height: 10),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
          childAspectRatio: 1.5,
          children: [
            _StatCard(
              label: 'Equipos',
              icon: Icons.inventory_2_outlined,
              color: AppTheme.primaryColor,
              stream: FirebaseFirestore.instance.collection('equipos').snapshots(),
              onTap: () => context.go('/inventario'),
            ),
            _StatCard(
              label: 'Reservas',
              icon: Icons.calendar_month_outlined,
              color: AppTheme.successColor,
              stream: FirebaseFirestore.instance.collection('reservas').snapshots(),
              onTap: () => context.go('/reservas'),
            ),
            _StatCard(
              label: 'Clientes',
              icon: Icons.people_outline,
              color: AppTheme.secondaryColor,
              stream: FirebaseFirestore.instance.collection('clientes').snapshots(),
              onTap: () => context.go('/clientes'),
            ),
            _StatCard(
              label: 'Pend. pago',
              icon: Icons.pending_actions_outlined,
              color: AppTheme.warningColor,
              stream: FirebaseFirestore.instance
                  .collection('reservas')
                  .where('estado', isEqualTo: 'pendiente_pago')
                  .snapshots(),
              onTap: () => context.go('/reservas'),
            ),
          ],
        ),

        const SizedBox(height: 24),

        // Acciones rápidas
        _SectionTitle('Acciones rápidas'),
        const SizedBox(height: 10),
        GridView.count(
          crossAxisCount: 3,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
          childAspectRatio: 1.1,
          children: [
            _AccionCard('Nueva\nreserva', Icons.add_circle_outline,
                AppTheme.primaryColor, () => context.go('/reservas/nueva')),
            _AccionCard('Combos', Icons.auto_awesome_outlined,
                const Color(0xFF5B9CF5), () => context.go('/combos')),
            _AccionCard('Inventario', Icons.inventory_2_outlined,
                AppTheme.secondaryColor, () => context.go('/inventario')),
            _AccionCard('Agregar\ncliente', Icons.person_add_outlined,
                AppTheme.successColor, () => context.go('/clientes')),
            _AccionCard('Cámara', Icons.camera_alt_outlined, Colors.purple,
                () => context.go('/camara')),
            _AccionCard('Mapa\neventos', Icons.location_on_outlined,
                Colors.teal, () => context.go('/ubicacion')),
          ],
        ),

        const SizedBox(height: 24),

        // Reservas pendientes de pago
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          _SectionTitle('Confirmar pagos'),
          TextButton(
            onPressed: () => context.go('/reservas'),
            child: const Text('Ver todas →'),
          ),
        ]),
        const SizedBox(height: 8),
        _PendientesStream(),

        const SizedBox(height: 24),

        // Seed data
        _SeedDataCard(onSeed: onSeed, seedLoading: seedLoading),
      ]),
    );
  }
}

// ──────────────────────────────────────────────────────────────
//  TAB 2: RESERVAS
// ──────────────────────────────────────────────────────────────
class _TabReservas extends StatefulWidget {
  const _TabReservas();

  @override
  State<_TabReservas> createState() => _TabReservasState();
}

class _TabReservasState extends State<_TabReservas> {
  String _filtro = 'todos';

  Future<void> _cambiarEstado(String id, String estado) async {
    await FirebaseFirestore.instance
        .collection('reservas')
        .doc(id)
        .update({'estado': estado});
  }

  @override
  Widget build(BuildContext context) {
    final filtros = {
      'todos': 'Todas',
      'pendiente_pago': 'Pend. pago',
      'confirmada': 'Confirmadas',
      'activa': 'Activas',
      'devuelta': 'Devueltas',
      'cancelada': 'Canceladas',
    };

    return Column(children: [
      // Filtros
      SizedBox(
        height: 44,
        child: ListView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          children: filtros.entries.map((e) {
            final sel = _filtro == e.key;
            return GestureDetector(
              onTap: () => setState(() => _filtro = e.key),
              child: Container(
                margin: const EdgeInsets.only(right: 8),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                decoration: BoxDecoration(
                  color: sel
                      ? AppTheme.primaryColor.withOpacity(0.2)
                      : AppTheme.bgCard,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: sel ? AppTheme.primaryColor : AppTheme.borderColor,
                    width: 0.5,
                  ),
                ),
                child: Text(e.value,
                    style: TextStyle(
                        color: sel
                            ? AppTheme.primaryColor
                            : AppTheme.textSecondary,
                        fontSize: 12)),
              ),
            );
          }).toList(),
        ),
      ),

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
            if (snap.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            final docs = snap.data?.docs ?? [];
            if (docs.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.calendar_month_outlined,
                        size: 60, color: AppTheme.textSecondary),
                    const SizedBox(height: 12),
                    Text('Sin reservas',
                        style:
                            const TextStyle(color: AppTheme.textSecondary)),
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: () => context.go('/reservas/nueva'),
                      icon: const Icon(Icons.add),
                      label: const Text('Nueva reserva'),
                    ),
                  ],
                ),
              );
            }
            return ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: docs.length,
              itemBuilder: (ctx, i) {
                final d = docs[i].data() as Map<String, dynamic>;
                final id = docs[i].id;
                final estado = d['estado'] ?? 'pendiente_pago';
                final total = _toDouble(d['total']);
                final tel = d['clienteTel'] ?? '';

                return _ReservaAdminCard(
                  id: id,
                  data: d,
                  total: total,
                  estado: estado,
                  tel: tel,
                  onCambiarEstado: _cambiarEstado,
                  onPdf: () => _generarPdf(d, total),
                  onWhatsApp: () {
                    if (tel.isNotEmpty) {
                      WhatsAppService.contactarPorReserva(
                        clienteNombre: d['clienteNombre'] ?? '',
                        clienteTel: tel,
                        equipoNombre: d['equipoNombre'] ?? d['comboId'] ?? '',
                        fechaInicio: d['fechaInicio'] ?? '',
                        fechaFin: d['fechaFin'] ?? '',
                        total: total,
                      );
                    }
                  },
                );
              },
            );
          },
        ),
      ),
      Padding(
        padding: const EdgeInsets.all(12),
        child: ElevatedButton.icon(
          onPressed: () => context.go('/reservas/nueva'),
          icon: const Icon(Icons.add),
          label: const Text('Nueva reserva'),
          style: ElevatedButton.styleFrom(
              minimumSize: const Size(double.infinity, 44)),
        ),
      ),
    ]);
  }

  Future<void> _generarPdf(Map<String, dynamic> d, double total) async {
    final items = <Map<String, dynamic>>[];
    final equipoNombre = d['equipoNombre'] ?? d['comboId'] ?? 'Equipo';
    if (equipoNombre.isNotEmpty) {
      items.add({
        'nombre': equipoNombre,
        'cantidad': 1,
        'precioPorDia': total,
      });
    }
    DateTime fi, ff;
    try {
      fi = DateTime.parse(d['fechaInicio']);
      ff = DateTime.parse(d['fechaFin']);
    } catch (_) {
      fi = DateTime.now();
      ff = DateTime.now().add(const Duration(days: 1));
    }
    await CotizacionPdfService.generarYCompartir(
      clienteNombre: d['clienteNombre'] ?? 'Cliente',
      clienteTel: d['clienteTel'] ?? '',
      clienteEmail: d['clienteEmail'] ?? '',
      items: items,
      fechaInicio: fi,
      fechaFin: ff,
      total: total,
      nota: d['nota'],
    );
  }

  double _toDouble(dynamic v) {
    if (v is int) return v.toDouble();
    if (v is double) return v;
    return double.tryParse('$v') ?? 0.0;
  }
}

// ──────────────────────────────────────────────────────────────
//  TAB 3: ANALYTICS
// ──────────────────────────────────────────────────────────────
class _TabAnalytics extends StatelessWidget {
  const _TabAnalytics();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        _SectionTitle('Inventario por categoría'),
        const SizedBox(height: 12),
        _CategoriasChart(),

        const SizedBox(height: 24),
        _SectionTitle('Ingresos por estado de reserva'),
        const SizedBox(height: 12),
        _IngresosStream(),

        const SizedBox(height: 24),
        _SectionTitle('Top 5 equipos más rentados'),
        const SizedBox(height: 12),
        _TopEquiposStream(),
      ]),
    );
  }
}

class _CategoriasChart extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot>(
      stream:
          FirebaseFirestore.instance.collection('equipos').snapshots(),
      builder: (ctx, snap) {
        if (!snap.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        final cats = <String, int>{};
        for (final doc in snap.data!.docs) {
          final d = doc.data() as Map<String, dynamic>;
          final cat = d['categoria'] ?? 'Otro';
          cats[cat] = (cats[cat] ?? 0) + 1;
        }
        if (cats.isEmpty) {
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Center(
                child: Text('Sin datos',
                    style: const TextStyle(color: AppTheme.textSecondary)),
              ),
            ),
          );
        }

        final catList = cats.entries.toList();
        final colors = [
          AppTheme.primaryColor,
          AppTheme.secondaryColor,
          AppTheme.successColor,
          const Color(0xFF5B9CF5),
          const Color(0xFFAB7DF8),
        ];

        return Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(children: [
              SizedBox(
                height: 200,
                child: BarChart(
                  BarChartData(
                    alignment: BarChartAlignment.spaceAround,
                    maxY: (cats.values
                                .reduce((a, b) => a > b ? a : b) *
                            1.3)
                        .toDouble(),
                    barGroups: catList.asMap().entries.map((e) {
                      return BarChartGroupData(
                        x: e.key,
                        barRods: [
                          BarChartRodData(
                            toY: e.value.value.toDouble(),
                            color: colors[e.key % colors.length],
                            width: 22,
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ],
                      );
                    }).toList(),
                    titlesData: FlTitlesData(
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: (v, _) {
                            final i = v.toInt();
                            if (i < 0 || i >= catList.length)
                              return const SizedBox();
                            final txt = catList[i].key.substring(
                                0,
                                catList[i].key.length > 4
                                    ? 4
                                    : catList[i].key.length);
                            return Text(txt,
                                style: const TextStyle(
                                    color: AppTheme.textSecondary,
                                    fontSize: 10));
                          },
                          reservedSize: 28,
                        ),
                      ),
                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: 28,
                          getTitlesWidget: (v, _) => Text(
                            v.toInt().toString(),
                            style: const TextStyle(
                                color: AppTheme.textSecondary,
                                fontSize: 10),
                          ),
                        ),
                      ),
                      rightTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false)),
                      topTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false)),
                    ),
                    gridData: FlGridData(
                      getDrawingHorizontalLine: (_) =>
                          const FlLine(color: AppTheme.borderColor, strokeWidth: 0.3),
                      drawVerticalLine: false,
                    ),
                    borderData: FlBorderData(show: false),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 12,
                runSpacing: 8,
                children: catList.asMap().entries.map((e) {
                  return Row(mainAxisSize: MainAxisSize.min, children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: colors[e.key % colors.length],
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text('${e.value.key} (${e.value.value})',
                        style: const TextStyle(
                            color: AppTheme.textSecondary,
                            fontSize: 11)),
                  ]);
                }).toList(),
              ),
            ]),
          ),
        );
      },
    );
  }
}

class _IngresosStream extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance.collection('reservas').snapshots(),
      builder: (ctx, snap) {
        if (!snap.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        double confirmadas = 0, pendientes = 0;
        for (final doc in snap.data!.docs) {
          final d = doc.data() as Map<String, dynamic>;
          final t = _toD(d['total']);
          if (d['estado'] == 'confirmada' || d['estado'] == 'activa') {
            confirmadas += t;
          } else if (d['estado'] == 'pendiente_pago') {
            pendientes += t;
          }
        }

        return Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(children: [
              _IngresoRow('Ingresos confirmados', confirmadas, AppTheme.successColor),
              const SizedBox(height: 12),
              _IngresoRow('Ingresos pendientes', pendientes, AppTheme.warningColor),
              const Divider(height: 24),
              _IngresoRow('Total potencial', confirmadas + pendientes, AppTheme.primaryColor),
            ]),
          ),
        );
      },
    );
  }

  double _toD(dynamic v) {
    if (v is int) return v.toDouble();
    if (v is double) return v;
    return double.tryParse('$v') ?? 0.0;
  }
}

class _IngresoRow extends StatelessWidget {
  final String label;
  final double valor;
  final Color color;
  const _IngresoRow(this.label, this.valor, this.color);

  @override
  Widget build(BuildContext context) {
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(label, style: const TextStyle(color: AppTheme.textSecondary)),
      Text('S/. ${valor.toStringAsFixed(0)}',
          style: TextStyle(
              color: color, fontWeight: FontWeight.w700, fontSize: 16)),
    ]);
  }
}

class _TopEquiposStream extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance.collection('equipos').snapshots(),
      builder: (ctx, snap) {
        if (!snap.hasData) return const CircularProgressIndicator();
        final docs = snap.data!.docs.take(5).toList();
        return Column(
          children: docs.asMap().entries.map((e) {
            final d = e.value.data() as Map<String, dynamic>;
            final total = d['cantidadTotal'] ?? 1;
            final disp = d['cantidadDisponible'] ?? total;
            final enUso = total - disp;
            final pct = total > 0 ? enUso / total : 0.0;
            return Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                child: Row(children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: AppTheme.primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Text('${e.key + 1}',
                          style: const TextStyle(
                              color: AppTheme.primaryColor,
                              fontWeight: FontWeight.w700)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(d['nombre'] ?? '',
                            style: Theme.of(ctx).textTheme.bodyMedium
                                ?.copyWith(fontWeight: FontWeight.w600),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis),
                        const SizedBox(height: 4),
                        LinearProgressIndicator(
                          value: pct.clamp(0, 1),
                          backgroundColor: AppTheme.borderColor,
                          valueColor: AlwaysStoppedAnimation<Color>(
                              enUso > 0 ? AppTheme.successColor : AppTheme.textSecondary),
                        ),
                        Text('$enUso/$total unidades en uso',
                            style: const TextStyle(
                                color: AppTheme.textSecondary, fontSize: 10)),
                      ],
                    ),
                  ),
                ]),
              ),
            );
          }).toList(),
        );
      },
    );
  }
}

// ──────────────────────────────────────────────────────────────
//  TAB 4: CONFIG
// ──────────────────────────────────────────────────────────────
class _TabConfig extends StatelessWidget {
  final User? user;
  final VoidCallback onCrearUsuarios;
  final bool usersLoading;
  const _TabConfig({
    this.user,
    required this.onCrearUsuarios,
    required this.usersLoading,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        _SectionTitle('Mi cuenta'),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(children: [
              Row(children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: AppTheme.primaryColor.withOpacity(0.15),
                  backgroundImage: user?.photoURL != null
                      ? NetworkImage(user!.photoURL!)
                      : null,
                  child: user?.photoURL == null
                      ? const Icon(Icons.person, color: AppTheme.primaryColor, size: 28)
                      : null,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(user?.displayName ?? 'Administrador',
                          style: Theme.of(context).textTheme.titleMedium),
                      Text(user?.email ?? '',
                          style: Theme.of(context).textTheme.bodySmall),
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppTheme.primaryColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Text('ADMIN',
                            style: TextStyle(
                                color: AppTheme.primaryColor,
                                fontSize: 10,
                                fontWeight: FontWeight.w700)),
                      ),
                    ],
                  ),
                ),
              ]),
            ]),
          ),
        ),

        const SizedBox(height: 20),
        _SectionTitle('Accesos directos'),
        const SizedBox(height: 8),
        _ConfigItem(Icons.inventory_2_outlined, 'Gestionar inventario',
            'Ver y editar equipos', () => context.go('/inventario')),
        _ConfigItem(Icons.people_outline, 'Gestionar clientes',
            'Ver y editar clientes', () => context.go('/clientes')),
        _ConfigItem(Icons.map_outlined, 'Mapa de eventos',
            'Ver ubicaciones activas', () => context.go('/ubicacion')),
        _ConfigItem(Icons.camera_alt_outlined, 'Fotografiar equipo',
            'Subir foto a Firebase', () => context.go('/camara')),
        _ConfigItem(Icons.auto_awesome_outlined, 'Combos y paquetes',
            'Ver/editar combos', () => context.go('/combos')),

        const SizedBox(height: 20),

        // ── Crear usuarios demo ───────────────────────────────
        _SectionTitle('Herramientas'),
        const SizedBox(height: 8),
        _SeedUsersCard(
            onCrear: onCrearUsuarios, loading: usersLoading),

        const SizedBox(height: 20),
        _SectionTitle('Cuenta'),
        const SizedBox(height: 8),
        Card(
          child: ListTile(
            leading: const Icon(Icons.logout, color: AppTheme.errorColor),
            title: const Text('Cerrar sesión',
                style: TextStyle(color: AppTheme.errorColor)),
            onTap: () async => await FirebaseAuth.instance.signOut(),
          ),
        ),
      ]),
    );
  }
}

class _ConfigItem extends StatelessWidget {
  final IconData icon;
  final String title, subtitle;
  final VoidCallback onTap;
  const _ConfigItem(this.icon, this.title, this.subtitle, this.onTap);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(icon, color: AppTheme.primaryColor),
        title: Text(title, style: Theme.of(context).textTheme.bodyMedium
            ?.copyWith(fontWeight: FontWeight.w500)),
        subtitle: Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
        trailing: const Icon(Icons.chevron_right, color: AppTheme.textSecondary),
        onTap: onTap,
      ),
    );
  }
}

// ──────────────────────────────────────────────────────────────
//  WIDGETS COMPARTIDOS
// ──────────────────────────────────────────────────────────────
class _PendientesStream extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('reservas')
          .where('estado', isEqualTo: 'pendiente_pago')
          .orderBy('creadoEn', descending: true)
          .limit(5)
          .snapshots(),
      builder: (ctx, snap) {
        final docs = snap.data?.docs ?? [];
        if (docs.isEmpty) {
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Center(
                child: Text('Sin pagos pendientes ✅',
                    style: const TextStyle(color: AppTheme.textSecondary)),
              ),
            ),
          );
        }
        return Column(
          children: docs.map((doc) {
            final d = doc.data() as Map<String, dynamic>;
            final total = _toDouble(d['total']);
            final tel = d['clienteTel'] ?? '';
            return _ReservaAdminCard(
              id: doc.id,
              data: d,
              total: total,
              estado: 'pendiente_pago',
              tel: tel,
              onCambiarEstado: (id, estado) async {
                await FirebaseFirestore.instance
                    .collection('reservas')
                    .doc(id)
                    .update({'estado': estado});
              },
              onWhatsApp: () {
                if (tel.isNotEmpty) {
                  WhatsAppService.contactarPorReserva(
                    clienteNombre: d['clienteNombre'] ?? '',
                    clienteTel: tel,
                    equipoNombre: d['equipoNombre'] ?? '',
                    fechaInicio: d['fechaInicio'] ?? '',
                    fechaFin: d['fechaFin'] ?? '',
                    total: total,
                  );
                }
              },
              onPdf: () async {
                final fi = _parseDate(d['fechaInicio']);
                final ff = _parseDate(d['fechaFin']);
                await CotizacionPdfService.generarYCompartir(
                  clienteNombre: d['clienteNombre'] ?? 'Cliente',
                  clienteTel: tel,
                  clienteEmail: d['clienteEmail'] ?? '',
                  items: [
                    {
                      'nombre': d['equipoNombre'] ?? 'Equipo',
                      'cantidad': 1,
                      'precioPorDia': total,
                    }
                  ],
                  fechaInicio: fi,
                  fechaFin: ff,
                  total: total,
                );
              },
            );
          }).toList(),
        );
      },
    );
  }

  double _toDouble(dynamic v) {
    if (v is int) return v.toDouble();
    if (v is double) return v;
    return double.tryParse('$v') ?? 0.0;
  }

  DateTime _parseDate(dynamic v) {
    try {
      return DateTime.parse(v.toString());
    } catch (_) {
      return DateTime.now();
    }
  }
}

class _ReservaAdminCard extends StatelessWidget {
  final String id, estado, tel;
  final Map<String, dynamic> data;
  final double total;
  final Future<void> Function(String, String) onCambiarEstado;
  final VoidCallback onWhatsApp;
  final VoidCallback onPdf;

  const _ReservaAdminCard({
    required this.id,
    required this.data,
    required this.total,
    required this.estado,
    required this.tel,
    required this.onCambiarEstado,
    required this.onWhatsApp,
    required this.onPdf,
  });

  @override
  Widget build(BuildContext context) {
    final Color color;
    final String label;
    switch (estado) {
      case 'confirmada':
        color = AppTheme.successColor;
        label = 'CONFIRMADA';
        break;
      case 'activa':
        color = const Color(0xFF5B9CF5);
        label = 'ACTIVA';
        break;
      case 'devuelta':
        color = AppTheme.textSecondary;
        label = 'DEVUELTA';
        break;
      case 'cancelada':
        color = AppTheme.errorColor;
        label = 'CANCELADA';
        break;
      default:
        color = AppTheme.warningColor;
        label = 'PEND. PAGO';
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: color.withOpacity(0.35), width: 0.8),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Expanded(
              child: Text(data['clienteNombre'] ?? 'Cliente',
                  style: Theme.of(context).textTheme.titleMedium,
                  overflow: TextOverflow.ellipsis),
            ),
            GestureDetector(
              onTap: () => _mostrarAcciones(context),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(children: [
                  Text(label,
                      style: TextStyle(
                          color: color, fontSize: 10, fontWeight: FontWeight.w600)),
                  const SizedBox(width: 2),
                  Icon(Icons.expand_more, color: color, size: 14),
                ]),
              ),
            ),
          ]),
          const SizedBox(height: 4),
          Text(data['equipoNombre'] ?? data['comboId'] ?? '',
              style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 4),
          Row(children: [
            const Icon(Icons.calendar_today,
                size: 12, color: AppTheme.textSecondary),
            const SizedBox(width: 4),
            Text(
              '${_fecha(data['fechaInicio'])} → ${_fecha(data['fechaFin'])}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ]),
          const SizedBox(height: 8),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('S/. ${total.toStringAsFixed(0)}',
                  style: const TextStyle(
                      color: AppTheme.primaryColor,
                      fontWeight: FontWeight.w700,
                      fontSize: 16)),
              Text('Adelanto 50%: S/. ${(total * 0.5).toStringAsFixed(0)}',
                  style: const TextStyle(
                      color: AppTheme.textSecondary, fontSize: 11)),
            ]),
            Row(children: [
              // PDF
              _IconoAccion(Icons.picture_as_pdf_outlined,
                  AppTheme.secondaryColor, onPdf),
              const SizedBox(width: 6),
              // WhatsApp
              _IconoAccion(
                  Icons.chat_outlined, const Color(0xFF25D366), onWhatsApp),
              const SizedBox(width: 6),
              // Confirmar
              if (estado == 'pendiente_pago')
                ElevatedButton(
                  onPressed: () => onCambiarEstado(id, 'confirmada'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.successColor,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 6),
                    minimumSize: Size.zero,
                  ),
                  child: const Text('Confirmar',
                      style:
                          TextStyle(color: Colors.white, fontSize: 12)),
                ),
            ]),
          ]),
        ]),
      ),
    );
  }

  void _mostrarAcciones(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.bgCard,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text('Cambiar estado',
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 16),
          Wrap(spacing: 8, runSpacing: 8, children: [
            _ChipAccion('✅ Confirmar pago', AppTheme.successColor,
                () {
              Navigator.pop(context);
              onCambiarEstado(id, 'confirmada');
            }),
            _ChipAccion('▶ Marcar activa', const Color(0xFF5B9CF5),
                () {
              Navigator.pop(context);
              onCambiarEstado(id, 'activa');
            }),
            _ChipAccion('↩ Devuelta', AppTheme.textSecondary, () {
              Navigator.pop(context);
              onCambiarEstado(id, 'devuelta');
            }),
            _ChipAccion('❌ Cancelar', AppTheme.errorColor, () {
              Navigator.pop(context);
              onCambiarEstado(id, 'cancelada');
            }),
          ]),
          const SizedBox(height: 12),
          Row(children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () {
                  Navigator.pop(context);
                  onPdf();
                },
                icon: const Icon(Icons.picture_as_pdf_outlined),
                label: const Text('Generar PDF'),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pop(context);
                  onWhatsApp();
                },
                icon: const Icon(Icons.chat_outlined),
                label: const Text('WhatsApp'),
                style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF25D366)),
              ),
            ),
          ]),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cerrar'),
            ),
          ),
        ]),
      ),
    );
  }

  Widget _ChipAccion(String label, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: color.withOpacity(0.15),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color.withOpacity(0.4)),
        ),
        child: Text(label,
            style: TextStyle(
                color: color, fontWeight: FontWeight.w500, fontSize: 13)),
      ),
    );
  }

  String _fecha(dynamic iso) {
    if (iso == null) return '-';
    try {
      final d = DateTime.parse(iso.toString());
      return '${d.day}/${d.month}/${d.year}';
    } catch (_) {
      return '-';
    }
  }
}

class _IconoAccion extends StatelessWidget {
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  const _IconoAccion(this.icon, this.color, this.onTap);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Icon(icon, color: color, size: 18),
      ),
    );
  }
}

class _SeedDataCard extends StatelessWidget {
  final VoidCallback onSeed;
  final bool seedLoading;
  const _SeedDataCard({required this.onSeed, required this.seedLoading});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side:
            BorderSide(color: AppTheme.primaryColor.withOpacity(0.2), width: 0.8),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.cloud_upload_outlined,
                color: AppTheme.primaryColor, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Cargar inventario demo',
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(fontWeight: FontWeight.w600)),
              Text('35 equipos AV reales del mercado',
                  style: Theme.of(context).textTheme.bodySmall),
            ]),
          ),
          const SizedBox(width: 8),
          ElevatedButton(
            onPressed: seedLoading ? null : onSeed,
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            ),
            child: seedLoading
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2))
                : const Text('Cargar', style: TextStyle(fontSize: 12)),
          ),
        ]),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final Stream<QuerySnapshot> stream;
  final VoidCallback onTap;

  const _StatCard({
    required this.label,
    required this.icon,
    required this.color,
    required this.stream,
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
                  Icon(icon, color: color, size: 22),
                  const SizedBox(height: 6),
                  Text('$count',
                      style: Theme.of(ctx)
                          .textTheme
                          .headlineLarge
                          ?.copyWith(color: color, fontWeight: FontWeight.w700)),
                  Text(label, style: Theme.of(ctx).textTheme.bodySmall),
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
  final String titulo;
  final IconData icono;
  final Color color;
  final VoidCallback onTap;
  const _AccionCard(this.titulo, this.icono, this.color, this.onTap);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppTheme.bgCard,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppTheme.borderColor, width: 0.5),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icono, color: color, size: 26),
            const SizedBox(height: 6),
            Text(titulo,
                style: Theme.of(context).textTheme.bodySmall,
                textAlign: TextAlign.center,
                maxLines: 2),
          ],
        ),
      ),
    );
  }
}

Widget _SectionTitle(String t) => Text(t,
    style: const TextStyle(
        color: AppTheme.textPrimary,
        fontWeight: FontWeight.w600,
        fontSize: 15));

double _toDouble(dynamic v) {
  if (v is int) return v.toDouble();
  if (v is double) return v;
  return double.tryParse('$v') ?? 0.0;
}

// Tarjeta para crear usuarios de prueba — jefe@aees.pe y cliente@aees.pe
class _SeedUsersCard extends StatelessWidget {
  final VoidCallback onCrear;
  final bool loading;
  const _SeedUsersCard({required this.onCrear, required this.loading});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(
            color: AppTheme.secondaryColor.withOpacity(0.25), width: 0.8),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: AppTheme.secondaryColor.withOpacity(0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.group_add_outlined,
                  color: AppTheme.secondaryColor, size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Crear usuarios demo',
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium
                          ?.copyWith(fontWeight: FontWeight.w600)),
                  const Text('jefe@aees.pe y cliente@aees.pe',
                      style: TextStyle(
                          color: AppTheme.textSecondary, fontSize: 11)),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: loading ? null : onCrear,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.secondaryColor,
                foregroundColor: Colors.black,
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              ),
              child: loading
                  ? const SizedBox(
                      width: 14,
                      height: 14,
                      child: CircularProgressIndicator(
                          strokeWidth: 2, color: Colors.black))
                  : const Text('Crear', style: TextStyle(fontSize: 12)),
            ),
          ]),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: AppTheme.warningColor.withOpacity(0.08),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Row(children: [
              Icon(Icons.warning_amber_outlined,
                  color: AppTheme.warningColor, size: 14),
              SizedBox(width: 6),
              Expanded(
                child: Text(
                  'Esto cerrará tu sesión. Deberás volver a iniciar sesión como admin.',
                  style: TextStyle(
                      color: AppTheme.warningColor, fontSize: 10),
                ),
              ),
            ]),
          ),
        ]),
      ),
    );
  }
}
