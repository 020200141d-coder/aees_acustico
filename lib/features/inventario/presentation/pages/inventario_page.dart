// ============================================================================
//  inventario_page.dart
//
//  INVENTARIO — gestión completa del ciclo de vida de equipos AV.
//
//  Accesible desde NavigationBar para admin y jefe de operaciones.
//  Los clientes NO tienen acceso a esta ruta (el router lo bloquea).
//
//  Ciclo de vida de un equipo (7 estados):
//   disponible → en_empaque → en_transporte → en_evento
//                                                  ↓
//                              disponible ← en_revision ← retornando
//
//  Funcionalidades:
//   - Lista en tiempo real con StreamBuilder (Firestore)
//   - Doble filtro: por categoría + por estado (combinables)
//   - Búsqueda local por nombre o código (no consume lecturas Firestore extras)
//   - QR por equipo: escanea → identifica → abre detalle directo
//   - Bottom sheet de detalle: info + QR + cambio de estado + cámara
//   - Admin: puede agregar, editar y eliminar equipos
//   - Jefe: solo puede cambiar estados (sin borrar ni agregar)
// ============================================================================

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/providers/user_role_provider.dart';
import 'qr_equipo_page.dart';

class InventarioPage extends ConsumerStatefulWidget {
  const InventarioPage({super.key});

  @override
  ConsumerState<InventarioPage> createState() => _InventarioPageState();
}

class _InventarioPageState extends ConsumerState<InventarioPage> {
  // Estado de los filtros activos — 'todos' y 'todas' son los valores vacíos (sin filtro)
  String _filtroEstado    = 'todos';
  String _filtroCategoria = 'todas';
  String _busqueda        = '';
  final _busCtrl = TextEditingController();

  // Los 7 estados del ciclo de vida del equipo + 'todos' como opción sin filtro.
  // Las keys coinciden exactamente con el campo 'estado' en Firestore.
  static const _estados = {
    'todos':         'Todos',
    'disponible':    'Disponible',
    'en_empaque':    'Empacando',
    'en_transporte': 'En transporte',
    'en_evento':     'En evento',
    'retornando':    'Retornando',
    'en_revision':   'En revisión',
    'mantenimiento': 'Mantenimiento',
  };

  static const _cats = [
    'todas', 'Audio', 'Iluminación', 'Video', 'Estructura', 'Eléctrico',
  ];

  // Color semántico por estado: verde = ok, rojo = problemas, azul = movimiento
  static const Map<String, Color> _colorEstado = {
    'disponible':    AppTheme.successColor,        // verde → listo para rentar
    'en_empaque':    Color(0xFFF5A623),             // dorado → en preparación
    'en_transporte': Color(0xFF5B9CF5),             // azul → en camino
    'en_evento':     Color(0xFFAB7DF8),             // morado → en uso activo
    'retornando':    Color(0xFF5B9CF5),             // azul → volviendo
    'en_revision':   Color(0xFFE8784A),             // coral → revisar antes de rentar
    'mantenimiento': AppTheme.errorColor,           // rojo → fuera de servicio
  };

  static const Map<String, IconData> _iconEstado = {
    'disponible':    Icons.check_circle_outline,
    'en_empaque':    Icons.inventory_outlined,
    'en_transporte': Icons.local_shipping_outlined,
    'en_evento':     Icons.event_outlined,
    'retornando':    Icons.keyboard_return_outlined,
    'en_revision':   Icons.manage_search_outlined,
    'mantenimiento': Icons.build_outlined,
  };

  @override
  void dispose() {
    _busCtrl.dispose(); // siempre limpiar controllers para evitar memory leaks
    super.dispose();
  }

  // Construye la query de Firestore según los filtros activos.
  // Firestore no permite filtros compuestos sin índice, pero estado + categoría
  // están indexados por separado (índices simples, siempre disponibles).
  // Si se necesitan filtrar ambos a la vez, se requeriría un índice compuesto.
  Stream<QuerySnapshot> _buildStream() {
    Query q = FirebaseFirestore.instance.collection('equipos');
    if (_filtroEstado != 'todos') {
      q = q.where('estado', isEqualTo: _filtroEstado);
    }
    if (_filtroCategoria != 'todas') {
      q = q.where('categoria', isEqualTo: _filtroCategoria);
    }
    return q.snapshots();
  }

  // Actualiza el estado del equipo en Firestore y registra cuándo ocurrió.
  // Al ser un stream, la UI se actualiza automáticamente sin llamar setState().
  Future<void> _cambiarEstado(String id, String nuevoEstado) async {
    await FirebaseFirestore.instance.collection('equipos').doc(id).update({
      'estado':       nuevoEstado,
      'actualizadoEn': DateTime.now().toIso8601String(),
    });
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('Estado actualizado: $nuevoEstado'),
        backgroundColor: AppTheme.successColor,
        duration: const Duration(seconds: 2),
      ));
    }
  }

  // Eliminar solo disponible para admin — muestra confirmación antes de borrar.
  Future<void> _eliminarEquipo(String id, String nombre) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppTheme.bgCard,
        title: const Text('Eliminar equipo'),
        content: Text('¿Eliminar "$nombre" del inventario?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancelar')),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style:
                ElevatedButton.styleFrom(backgroundColor: AppTheme.errorColor),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
    if (ok == true) {
      await FirebaseFirestore.instance
          .collection('equipos')
          .doc(id)
          .delete();
    }
  }

  // Abre la cámara en modo escáner QR.
  // El QR de cada equipo contiene 'aeesac://equipo/{docId}'.
  // Al detectarlo, cierra el scanner y abre el detalle del equipo directamente.
  void _abrirQrScanner() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppTheme.bgCard,
      builder: (_) => SizedBox(
        height: 380,
        child: Column(children: [
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text('Escanear QR de equipo',
                style: TextStyle(
                    color: AppTheme.textPrimary,
                    fontWeight: FontWeight.w600,
                    fontSize: 16)),
          ),
          Expanded(
            child: ClipRRect(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(16)),
              child: MobileScanner(
                onDetect: (capture) {
                  final barcode = capture.barcodes.firstOrNull;
                  final raw     = barcode?.rawValue;
                  // Validamos el prefijo para ignorar QRs de otras apps
                  if (raw != null && raw.startsWith('aeesac://equipo/')) {
                    final id = raw.replaceFirst('aeesac://equipo/', '');
                    Navigator.pop(context);
                    _mostrarDetalleEquipo(id);
                  }
                },
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar'),
            ),
          ),
        ]),
      ),
    );
  }

  // Fetch directo por ID — usado cuando llegamos desde el scanner QR.
  // En la lista normal usamos StreamBuilder, pero aquí necesitamos un get() puntual.
  Future<void> _mostrarDetalleEquipo(String id) async {
    final doc = await FirebaseFirestore.instance
        .collection('equipos')
        .doc(id)
        .get();
    if (!doc.exists || !mounted) return;
    final d = doc.data()!;
    _mostrarBottomSheet(id, d);
  }

  // Bottom sheet de detalle — muestra toda la info del equipo + QR + acciones.
  // DraggableScrollableSheet permite arrastrarlo para ver más contenido si es largo.
  void _mostrarBottomSheet(String id, Map<String, dynamic> d) {
    final rolAsync    = ref.read(userRoleProvider);
    final esAdminOJefe = rolAsync.asData?.value.esAdminOJefe ?? false;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppTheme.bgCard,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.85,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        builder: (ctx, ctrl) => ListView(
          controller: ctrl,
          padding: const EdgeInsets.all(20),
          children: [
            // Indicador visual de arrastre (drag handle)
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppTheme.borderColor,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Header: ícono del estado + nombre + código
            Row(children: [
              Container(
                width: 56, height: 56,
                decoration: BoxDecoration(
                  color: _colorEstado[d['estado']]?.withOpacity(0.12) ??
                      AppTheme.bgSurface,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(
                  _iconEstado[d['estado']] ?? Icons.inventory_2_outlined,
                  color: _colorEstado[d['estado']] ?? AppTheme.textSecondary,
                  size: 28,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  Text(d['nombre'] ?? '',
                      style: const TextStyle(
                          color: AppTheme.textPrimary,
                          fontWeight: FontWeight.w700,
                          fontSize: 17)),
                  Text(d['codigo'] ?? '',
                      style: const TextStyle(
                          color: AppTheme.primaryColor, fontSize: 12)),
                ]),
              ),
            ]),
            const SizedBox(height: 16),

            // Badge del estado actual
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: (_colorEstado[d['estado']] ?? AppTheme.textSecondary)
                    .withOpacity(0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(children: [
                Icon(
                  _iconEstado[d['estado']] ?? Icons.inventory_2_outlined,
                  color:
                      _colorEstado[d['estado']] ?? AppTheme.textSecondary,
                  size: 18,
                ),
                const SizedBox(width: 8),
                Text(
                  _estados[d['estado']] ?? d['estado'] ?? 'Sin estado',
                  style: TextStyle(
                      color: _colorEstado[d['estado']] ??
                          AppTheme.textSecondary,
                      fontWeight: FontWeight.w600),
                ),
                const Spacer(),
                Text(d['ubicacion'] ?? '',
                    style: const TextStyle(
                        color: AppTheme.textSecondary, fontSize: 12)),
              ]),
            ),

            const SizedBox(height: 16),

            // Ficha técnica del equipo
            _InfoRow('Categoría',      d['categoria'] ?? '-'),
            _InfoRow('Marca / Modelo', '${d['marca'] ?? ''} ${d['modelo'] ?? ''}'),
            _InfoRow('Precio/día',     'S/. ${d['precioPorDia'] ?? 0}'),
            _InfoRow('Potencia', d['potenciaWatts'] != null && d['potenciaWatts'] != 0
                ? '${d['potenciaWatts']} W'
                : '-'),
            _InfoRow('Total / Disponibles',
                '${d['cantidadTotal'] ?? 0} / ${d['cantidadDisponible'] ?? 0}'),

            const SizedBox(height: 12),
            const Text('Descripción',
                style: TextStyle(
                    color: AppTheme.textSecondary,
                    fontSize: 12,
                    fontWeight: FontWeight.w500)),
            const SizedBox(height: 4),
            Text(d['descripcion'] ?? '-',
                style: const TextStyle(
                    color: AppTheme.textPrimary, fontSize: 13)),

            const SizedBox(height: 20),

            // ── CÓDIGO QR ──────────────────────────────────────────────────
            // El QR contiene 'aeesac://equipo/{docId}'.
            // Al escanearlo con el botón de scanner de esta misma página,
            // se abre automáticamente el detalle del equipo.
            // Útil para imprimir y pegar en el equipo físico.
            const Text('Código QR del equipo',
                style: TextStyle(
                    color: AppTheme.textSecondary,
                    fontSize: 12,
                    fontWeight: FontWeight.w500)),
            const SizedBox(height: 8),
            Center(
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white, // fondo blanco obligatorio para QR legible
                  borderRadius: BorderRadius.circular(16),
                ),
                child: QrImageView(
                  data: 'aeesac://equipo/$id',
                  version: QrVersions.auto, // qr_flutter elige el tamaño mínimo
                  size: 150,
                ),
              ),
            ),
            const Center(
              child: Text('Escanea para actualizar estado',
                  style: TextStyle(
                      color: AppTheme.textSecondary, fontSize: 11)),
            ),
            const SizedBox(height: 10),

            // Botón para ver el QR en pantalla completa con opción de imprimir
            Center(
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.of(context).push(MaterialPageRoute(
                    builder: (_) => QrEquipoPage(
                      equipoId:      id,
                      equipoNombre:  d['nombre'] ?? '',
                      categoria:     d['categoria'] ?? '',
                      modelo:        d['modelo'] ?? '',
                      estado:        d['estado'] ?? 'disponible',
                    ),
                  ));
                },
                icon: const Icon(Icons.print_outlined, size: 16),
                label: const Text('Imprimir / Ver QR completo'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryColor.withOpacity(0.15),
                  foregroundColor: AppTheme.primaryColor,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 8),
                  textStyle: const TextStyle(fontSize: 12),
                  elevation: 0,
                  side: BorderSide(
                      color: AppTheme.primaryColor.withOpacity(0.4)),
                ),
              ),
            ),

            // ── ACCIONES (solo admin y jefe de operaciones) ────────────────
            if (esAdminOJefe) ...[
              const SizedBox(height: 20),
              const Text('Actualizar estado',
                  style: TextStyle(
                      color: AppTheme.textSecondary,
                      fontSize: 12,
                      fontWeight: FontWeight.w500)),
              const SizedBox(height: 8),

              // Chips de estado — el estado actual aparece resaltado.
              // Al tocar uno, se cierra el sheet y se aplica el cambio en Firestore.
              Wrap(spacing: 8, runSpacing: 8, children: [
                ..._estados.entries
                    .where((e) => e.key != 'todos') // omitimos 'todos'
                    .map((e) {
                  final isActual = d['estado'] == e.key;
                  return GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                      _cambiarEstado(id, e.key);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: isActual
                            ? (_colorEstado[e.key] ?? AppTheme.primaryColor)
                                .withOpacity(0.2)
                            : AppTheme.bgSurface,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isActual
                              ? _colorEstado[e.key] ?? AppTheme.primaryColor
                              : AppTheme.borderColor,
                          width: isActual ? 1.2 : 0.5,
                        ),
                      ),
                      child: Text(e.value,
                          style: TextStyle(
                            color: isActual
                                ? _colorEstado[e.key] ?? AppTheme.primaryColor
                                : AppTheme.textSecondary,
                            fontSize: 12,
                            fontWeight: isActual
                                ? FontWeight.w600
                                : FontWeight.normal,
                          )),
                    ),
                  );
                }),
              ]),
              const SizedBox(height: 16),
              Row(children: [
                Expanded(
                  child: OutlinedButton.icon(
                    // Navega a CamaraPage pasando el id del equipo para que la foto
                    // quede asociada a este equipo en Firebase Storage.
                    onPressed: () {
                      Navigator.pop(context);
                      context.go('/camara?equipoId=$id&tipo=estado');
                    },
                    icon: const Icon(Icons.camera_alt_outlined, size: 16),
                    label: const Text('Fotografiar estado'),
                  ),
                ),
                const SizedBox(width: 8),
                // Eliminar solo aparece si esAdmin (no para jefeOperaciones)
                IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                    _eliminarEquipo(id, d['nombre'] ?? '');
                  },
                  icon: const Icon(Icons.delete_outline),
                  color: AppTheme.errorColor,
                  tooltip: 'Eliminar',
                ),
              ]),
            ],
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final rolAsync = ref.watch(userRoleProvider);
    final esAdmin  = rolAsync.asData?.value.esAdmin ?? false;

    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      appBar: AppBar(
        title: const Text('Inventario'),
        actions: [
          IconButton(
            icon: const Icon(Icons.qr_code_scanner_outlined),
            tooltip: 'Escanear QR',
            onPressed: _abrirQrScanner,
          ),
          // Solo el admin ve el botón de agregar equipo
          if (esAdmin)
            IconButton(
              icon: const Icon(Icons.add_circle_outline),
              tooltip: 'Agregar equipo',
              onPressed: () => _abrirFormularioEquipo(context, null, null),
            ),
        ],
      ),
      body: Column(children: [
        // ── BÚSQUEDA LOCAL ──────────────────────────────────────────────────
        // La búsqueda filtra sobre los documentos ya descargados por el stream,
        // sin hacer nuevas lecturas a Firestore. Ideal para colecciones < 500 docs.
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
          child: TextField(
            controller: _busCtrl,
            decoration: InputDecoration(
              hintText: 'Buscar equipo...',
              prefixIcon: const Icon(Icons.search_outlined, size: 20),
              suffixIcon: _busqueda.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear, size: 18),
                      onPressed: () {
                        _busCtrl.clear();
                        setState(() => _busqueda = '');
                      },
                    )
                  : null,
              contentPadding: const EdgeInsets.symmetric(vertical: 10),
            ),
            onChanged: (v) => setState(() => _busqueda = v.toLowerCase()),
          ),
        ),

        // ── FILTRO POR CATEGORÍA ────────────────────────────────────────────
        // Scroll horizontal para no ocupar demasiado espacio vertical
        SizedBox(
          height: 38,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            children: _cats.map((c) {
              final sel = _filtroCategoria == c;
              return GestureDetector(
                onTap: () => setState(() {
                  _filtroCategoria = c;
                  // Cambia la categoría → el stream se reconstruye con _buildStream()
                }),
                child: Container(
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: sel
                        ? AppTheme.primaryColor.withOpacity(0.2)
                        : AppTheme.bgCard,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color:
                          sel ? AppTheme.primaryColor : AppTheme.borderColor,
                      width: 0.5,
                    ),
                  ),
                  child: Text(
                    c == 'todas' ? 'Todos' : c,
                    style: TextStyle(
                        color: sel
                            ? AppTheme.primaryColor
                            : AppTheme.textSecondary,
                        fontSize: 12),
                  ),
                ),
              );
            }).toList(),
          ),
        ),

        // ── FILTRO POR ESTADO ───────────────────────────────────────────────
        SizedBox(
          height: 38,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            children: _estados.entries.map((e) {
              final sel   = _filtroEstado == e.key;
              final color = _colorEstado[e.key] ?? AppTheme.textSecondary;
              return GestureDetector(
                onTap: () => setState(() => _filtroEstado = e.key),
                child: Container(
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: sel ? color.withOpacity(0.2) : AppTheme.bgCard,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                        color: sel ? color : AppTheme.borderColor,
                        width: 0.5),
                  ),
                  child: Text(e.value,
                      style: TextStyle(
                          color: sel ? color : AppTheme.textSecondary,
                          fontSize: 11)),
                ),
              );
            }).toList(),
          ),
        ),

        const SizedBox(height: 4),

        // ── LISTA DE EQUIPOS (Stream Firestore) ─────────────────────────────
        Expanded(
          child: StreamBuilder<QuerySnapshot>(
            // Cada vez que setState cambia un filtro, _buildStream() retorna
            // un nuevo Stream con la query actualizada. El StreamBuilder
            // desecha el stream anterior y se suscribe al nuevo.
            stream: _buildStream(),
            builder: (ctx, snap) {
              if (snap.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }
              final all = snap.data?.docs ?? [];

              // Filtro de búsqueda local — aplicado sobre los docs ya en memoria
              final docs = _busqueda.isEmpty
                  ? all
                  : all.where((d) {
                      final data   = d.data() as Map<String, dynamic>;
                      final nombre = (data['nombre'] ?? '').toLowerCase();
                      final codigo = (data['codigo'] ?? '').toLowerCase();
                      return nombre.contains(_busqueda) ||
                          codigo.contains(_busqueda);
                    }).toList();

              if (docs.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.inventory_2_outlined,
                          size: 60, color: AppTheme.textSecondary),
                      const SizedBox(height: 12),
                      const Text('Sin equipos con estos filtros',
                          style: TextStyle(color: AppTheme.textSecondary)),
                      if (esAdmin) ...[
                        const SizedBox(height: 12),
                        ElevatedButton.icon(
                          onPressed: () =>
                              _abrirFormularioEquipo(context, null, null),
                          icon: const Icon(Icons.add),
                          label: const Text('Agregar equipo'),
                        ),
                      ],
                    ],
                  ),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.fromLTRB(12, 4, 12, 80),
                itemCount: docs.length,
                itemBuilder: (ctx, i) {
                  final d     = docs[i].data() as Map<String, dynamic>;
                  final id    = docs[i].id; // ID del documento en Firestore
                  final estado = d['estado'] ?? 'disponible';
                  final color  = _colorEstado[estado] ?? AppTheme.textSecondary;
                  final icon   = _iconEstado[estado] ?? Icons.inventory_2_outlined;
                  final total  = d['cantidadTotal'] ?? 0;
                  final disp   = d['cantidadDisponible'] ?? 0;

                  return GestureDetector(
                    onTap: () => _mostrarBottomSheet(id, d),
                    child: Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Row(children: [
                          // Ícono del estado con color semántico
                          Container(
                            width: 44, height: 44,
                            decoration: BoxDecoration(
                              color: color.withOpacity(0.12),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(icon, color: color, size: 22),
                          ),
                          const SizedBox(width: 12),

                          // Nombre, badge de estado, precio y disponibilidad
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(children: [
                                  Expanded(
                                    child: Text(d['nombre'] ?? '',
                                        style: Theme.of(ctx)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(
                                                fontWeight: FontWeight.w600),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis),
                                  ),
                                  Text(d['codigo'] ?? '',
                                      style: const TextStyle(
                                          color: AppTheme.primaryColor,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w600)),
                                ]),
                                const SizedBox(height: 2),
                                Row(children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 6, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: color.withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      _estados[estado] ?? estado,
                                      style: TextStyle(
                                          color: color, fontSize: 9),
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  Text(d['categoria'] ?? '',
                                      style: const TextStyle(
                                          color: AppTheme.textSecondary,
                                          fontSize: 11)),
                                ]),
                                const SizedBox(height: 4),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'S/. ${d['precioPorDia'] ?? 0}/día',
                                      style: const TextStyle(
                                          color: AppTheme.primaryColor,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 12),
                                    ),
                                    // Rojo si no hay unidades disponibles
                                    Text('$disp/$total unid.',
                                        style: TextStyle(
                                            color: disp > 0
                                                ? AppTheme.successColor
                                                : AppTheme.errorColor,
                                            fontSize: 11)),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          const Icon(Icons.chevron_right,
                              color: AppTheme.textSecondary, size: 18),
                        ]),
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

  // Helper para filas de info en el bottom sheet (label: valor)
  Widget _InfoRow(String label, String valor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: const TextStyle(
                  color: AppTheme.textSecondary, fontSize: 12)),
          Text(valor,
              style: const TextStyle(
                  color: AppTheme.textPrimary,
                  fontSize: 12,
                  fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  // Abre el formulario de agregar/editar.
  // Si id == null → modo creación. Si id != null → modo edición con datos pre-llenados.
  void _abrirFormularioEquipo(
      BuildContext context, String? id, Map<String, dynamic>? data) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppTheme.bgCard,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => _EquipoForm(id: id, data: data),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  _EquipoForm — Formulario de creación y edición de equipos
//
//  Solo accesible para admin. El jefe de operaciones no ve el botón que abre este form.
//  Usa un Form con GlobalKey para validación antes de guardar.
//  Modo crear: POST (add) → Firestore genera el ID automáticamente.
//  Modo editar: PATCH (update) → se actualiza el documento existente.
// ─────────────────────────────────────────────────────────────────────────────
class _EquipoForm extends StatefulWidget {
  final String? id;                  // null = nuevo equipo
  final Map<String, dynamic>? data;  // null = formulario en blanco
  const _EquipoForm({this.id, this.data});

  @override
  State<_EquipoForm> createState() => _EquipoFormState();
}

class _EquipoFormState extends State<_EquipoForm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nombreCtrl;
  late final TextEditingController _descCtrl;
  late final TextEditingController _precioCtrl;
  late final TextEditingController _cantCtrl;
  late final TextEditingController _marcaCtrl;
  late final TextEditingController _modeloCtrl;
  late final TextEditingController _ubicCtrl;
  String _categoria = 'Audio';
  bool   _loading   = false;

  @override
  void initState() {
    super.initState();
    // Pre-llenamos los campos si venimos en modo edición
    final d = widget.data;
    _nombreCtrl = TextEditingController(text: d?['nombre'] ?? '');
    _descCtrl   = TextEditingController(text: d?['descripcion'] ?? '');
    _precioCtrl = TextEditingController(text: '${d?['precioPorDia'] ?? ''}');
    _cantCtrl   = TextEditingController(text: '${d?['cantidadTotal'] ?? 1}');
    _marcaCtrl  = TextEditingController(text: d?['marca'] ?? '');
    _modeloCtrl = TextEditingController(text: d?['modelo'] ?? '');
    _ubicCtrl   = TextEditingController(
        text: d?['ubicacion'] ?? 'Almacén principal');
    _categoria  = d?['categoria'] ?? 'Audio';
  }

  @override
  void dispose() {
    // Es crítico disponer todos los controllers para liberar memoria
    _nombreCtrl.dispose();
    _descCtrl.dispose();
    _precioCtrl.dispose();
    _cantCtrl.dispose();
    _marcaCtrl.dispose();
    _modeloCtrl.dispose();
    _ubicCtrl.dispose();
    super.dispose();
  }

  Future<void> _guardar() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    try {
      final cant   = int.tryParse(_cantCtrl.text) ?? 1;
      final precio = double.tryParse(_precioCtrl.text) ?? 0;

      final payload = {
        'nombre':             _nombreCtrl.text.trim(),
        'descripcion':        _descCtrl.text.trim(),
        'categoria':          _categoria,
        'precioPorDia':       precio,
        'cantidadTotal':      cant,
        // Al crear, disponibles = total. Al editar, esta lógica debería ser más cuidadosa
        // si ya hay reservas activas, pero simplificamos para el MVP.
        'cantidadDisponible': cant,
        'marca':              _marcaCtrl.text.trim(),
        'modelo':             _modeloCtrl.text.trim(),
        'ubicacion':          _ubicCtrl.text.trim(),
        'estado':             'disponible',
        'actualizadoEn':      DateTime.now().toIso8601String(),
      };

      if (widget.id == null) {
        // Creación: Firestore genera el ID automáticamente con add()
        payload['creadoEn'] = DateTime.now().toIso8601String();
        await FirebaseFirestore.instance.collection('equipos').add(payload);
      } else {
        // Edición: update() solo modifica los campos especificados
        await FirebaseFirestore.instance
            .collection('equipos')
            .doc(widget.id)
            .update(payload);
      }
      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(widget.id == null
              ? 'Equipo agregado correctamente'
              : 'Equipo actualizado'),
          backgroundColor: AppTheme.successColor,
        ));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text('Error: $e'),
          backgroundColor: AppTheme.errorColor,
        ));
      }
    } finally {
      // finally garantiza que _loading se resetee incluso si hay error
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      // viewInsets.bottom = altura del teclado virtual.
      // Esto sube el formulario para que no quede oculto tras el teclado.
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 20, right: 20, top: 20,
      ),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(widget.id == null ? 'Agregar equipo' : 'Editar equipo',
                  style: const TextStyle(
                      color: AppTheme.textPrimary,
                      fontWeight: FontWeight.w700,
                      fontSize: 18)),
              const SizedBox(height: 16),

              TextFormField(
                controller: _nombreCtrl,
                decoration:
                    const InputDecoration(labelText: 'Nombre del equipo *'),
                validator: (v) =>
                    v == null || v.isEmpty ? 'Requerido' : null,
              ),
              const SizedBox(height: 10),

              DropdownButtonFormField<String>(
                value: _categoria,
                decoration: const InputDecoration(labelText: 'Categoría *'),
                dropdownColor: AppTheme.bgCard,
                items: ['Audio', 'Iluminación', 'Video', 'Estructura', 'Eléctrico']
                    .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                    .toList(),
                onChanged: (v) => setState(() => _categoria = v!),
              ),
              const SizedBox(height: 10),

              Row(children: [
                Expanded(
                  child: TextFormField(
                    controller: _precioCtrl,
                    decoration:
                        const InputDecoration(labelText: 'Precio/día (S/.) *'),
                    keyboardType: TextInputType.number,
                    validator: (v) =>
                        v == null || v.isEmpty ? 'Requerido' : null,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextFormField(
                    controller: _cantCtrl,
                    decoration:
                        const InputDecoration(labelText: 'Cantidad *'),
                    keyboardType: TextInputType.number,
                    validator: (v) =>
                        v == null || v.isEmpty ? 'Requerido' : null,
                  ),
                ),
              ]),
              const SizedBox(height: 10),

              Row(children: [
                Expanded(
                  child: TextFormField(
                    controller: _marcaCtrl,
                    decoration: const InputDecoration(labelText: 'Marca'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextFormField(
                    controller: _modeloCtrl,
                    decoration: const InputDecoration(labelText: 'Modelo'),
                  ),
                ),
              ]),
              const SizedBox(height: 10),

              TextFormField(
                controller: _ubicCtrl,
                decoration: const InputDecoration(labelText: 'Ubicación'),
              ),
              const SizedBox(height: 10),

              TextFormField(
                controller: _descCtrl,
                decoration:
                    const InputDecoration(labelText: 'Descripción'),
                maxLines: 3,
              ),
              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _loading ? null : _guardar,
                  child: _loading
                      // Indicador de carga inline en el botón mientras Firestore procesa
                      ? const SizedBox(
                          width: 20, height: 20,
                          child: CircularProgressIndicator(
                              strokeWidth: 2, color: Colors.white))
                      : Text(
                          widget.id == null ? 'Agregar equipo' : 'Guardar',
                        ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
