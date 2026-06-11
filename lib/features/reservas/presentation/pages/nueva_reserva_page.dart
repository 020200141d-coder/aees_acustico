import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';

const _preciosCombos = {
  'combo_basico_50':     180.0,
  'combo_matrimonio':    550.0,
  'combo_corporativo':   420.0,
  'combo_fiesta_grande': 920.0,
  'combo_produccion':   1800.0,
};

const _nombresCombos = {
  'combo_basico_50':     'Combo Básico — hasta 50 personas',
  'combo_matrimonio':    'Combo Matrimonio — 50 a 200 personas',
  'combo_corporativo':   'Combo Corporativo — 50 a 200 personas',
  'combo_fiesta_grande': 'Combo Fiesta Grande — 150 a 350 personas',
  'combo_produccion':    'Combo Producción — 300+ personas',
};

class NuevaReservaPage extends StatefulWidget {
  final String? equipoId;
  final String? comboId;
  const NuevaReservaPage({super.key, this.equipoId, this.comboId});

  @override
  State<NuevaReservaPage> createState() => _NuevaReservaPageState();
}

class _NuevaReservaPageState extends State<NuevaReservaPage> {
  final _nombreCtrl = TextEditingController();
  final _telCtrl    = TextEditingController();
  final _emailCtrl  = TextEditingController(); // ← NUEVO
  final _notaCtrl   = TextEditingController();

  DateTime? _inicio;
  DateTime? _fin;
  bool _guardando = false;

  Map<String, dynamic>? _equipoData;
  String? _equipoId;
  String? _comboId;
  List<QueryDocumentSnapshot> _equipos = [];

  @override
  void initState() {
    super.initState();
    _equipoId = widget.equipoId;
    _comboId  = widget.comboId;
    _cargarEquipos();
    if (widget.equipoId != null && widget.equipoId!.isNotEmpty) {
      _cargarEquipo(widget.equipoId!);
    }
  }

  Future<void> _cargarEquipos() async {
    try {
      final snap = await FirebaseFirestore.instance
          .collection('equipos')
          .where('cantidadDisponible', isGreaterThan: 0)
          .get();
      if (mounted) setState(() => _equipos = snap.docs);
    } catch (_) {}
  }

  Future<void> _cargarEquipo(String id) async {
    try {
      final doc = await FirebaseFirestore.instance
          .collection('equipos').doc(id).get();
      if (doc.exists && mounted) {
        setState(() {
          _equipoData = doc.data();
          _equipoId   = id;
          _comboId    = null;
        });
      }
    } catch (_) {}
  }

  double get _precio {
    if (_equipoData != null) {
      final p = _equipoData!['precioPorDia'];
      if (p is int)    return p.toDouble();
      if (p is double) return p;
      if (p is String) return double.tryParse(p) ?? 0.0;
    }
    if (_comboId != null) {
      return _preciosCombos[_comboId] ?? 0.0;
    }
    return 0.0;
  }

  String get _nombreItem {
    if (_equipoData != null) return _equipoData!['nombre'] ?? '';
    if (_comboId != null) {
      return _nombresCombos[_comboId] ?? _comboId!;
    }
    return '';
  }

  int get _dias {
    if (_inicio == null || _fin == null) return 0;
    final d = _fin!.difference(_inicio!).inDays;
    return d < 1 ? 1 : d;
  }

  double get _total    => _precio * _dias;
  double get _adelanto => _total * 0.5;

  Future<void> _selFecha(bool esInicio) async {
    final hoy = DateTime.now();
    final f = await showDatePicker(
      context: context,
      initialDate: esInicio ? hoy : (_inicio ?? hoy),
      firstDate: hoy,
      lastDate: hoy.add(const Duration(days: 365)),
    );
    if (f != null && mounted) {
      setState(() {
        if (esInicio) {
          _inicio = f;
          if (_fin != null && _fin!.isBefore(f)) _fin = null;
        } else {
          _fin = f;
        }
      });
    }
  }

  Future<void> _guardar() async {
    if (_nombreCtrl.text.trim().isEmpty) {
      _snack('Ingresa el nombre del cliente', error: true);
      return;
    }
    if (_inicio == null || _fin == null) {
      _snack('Selecciona las fechas', error: true);
      return;
    }
    if (_equipoId == null && _comboId == null) {
      _snack('Selecciona un equipo o combo', error: true);
      return;
    }
    if (_precio <= 0) {
      _snack('No se pudo obtener el precio', error: true);
      return;
    }

    setState(() => _guardando = true);

    final scaffold = ScaffoldMessenger.of(context);

    try {
      await FirebaseFirestore.instance
          .collection('reservas')
          .add({
        'clienteNombre': _nombreCtrl.text.trim(),
        'clienteTel':    _telCtrl.text.trim(),
        'clienteEmail':  _emailCtrl.text.trim(), // ← NUEVO
        'equipoId':      _equipoId ?? '',
        'equipoNombre':  _nombreItem,
        'comboId':       _comboId ?? '',
        'fechaInicio':   _inicio!.toIso8601String(),
        'fechaFin':      _fin!.toIso8601String(),
        'dias':          _dias,
        'precioPorDia':  _precio,
        'total':         _total,
        'adelanto50':    _adelanto,
        'estado':        'pendiente_pago',
        'nota':          _notaCtrl.text.trim(),
        'creadoEn':      DateTime.now().toIso8601String(),
      }).timeout(
        const Duration(seconds: 10),
        onTimeout: () => throw Exception('Tiempo agotado'),
      );

      // Actualizar disponibilidad del equipo
      if (_equipoId != null && _equipoData != null) {
        final disp = _equipoData!['cantidadDisponible'] ?? 1;
        final dispInt = disp is int ? disp : (disp as num).toInt();
        final nueva = (dispInt - 1).clamp(0, 999);
        await FirebaseFirestore.instance
            .collection('equipos')
            .doc(_equipoId)
            .update({
          'cantidadDisponible': nueva,
          'estado': nueva <= 0 ? 'reservado' : 'disponible',
          'fechaLibreDesde': _fin!.toIso8601String(),
        });
      }

      scaffold.showSnackBar(SnackBar(
        content: Text(
          '✅ Reserva creada · '
          'Adelanto 50%: S/.${_adelanto.toStringAsFixed(0)}',
        ),
        backgroundColor: AppTheme.successColor,
        duration: const Duration(seconds: 4),
      ));

      if (mounted) context.go('/reservas');

    } catch (e) {
      setState(() => _guardando = false);
      scaffold.showSnackBar(SnackBar(
        content: Text('Error: $e'),
        backgroundColor: AppTheme.errorColor,
      ));
    }
  }

  void _snack(String txt, {required bool error}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(txt),
      backgroundColor:
          error ? AppTheme.errorColor : AppTheme.successColor,
      duration: const Duration(seconds: 3),
    ));
  }

  @override
  void dispose() {
    _nombreCtrl.dispose();
    _telCtrl.dispose();
    _emailCtrl.dispose();
    _notaCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      appBar: AppBar(
        title: const Text('Nueva Reserva'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => context.canPop()
              ? context.pop()
              : context.go('/reservas'),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ── Combos ───────────────────────────────────
            Text('Selecciona un combo',
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            ..._nombresCombos.entries.map((e) => Card(
              margin: const EdgeInsets.only(bottom: 6),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(
                  color: _comboId == e.key
                      ? AppTheme.primaryColor
                      : AppTheme.borderColor,
                  width: _comboId == e.key ? 1.5 : 0.5,
                ),
              ),
              child: ListTile(
                leading: Icon(Icons.star,
                    color: _comboId == e.key
                        ? AppTheme.primaryColor
                        : AppTheme.textSecondary),
                title: Text(e.value,
                    style: TextStyle(
                      color: _comboId == e.key
                          ? AppTheme.primaryColor
                          : AppTheme.textPrimary,
                      fontSize: 13,
                    )),
                subtitle: Text(
                  'S/.${_preciosCombos[e.key]!.toStringAsFixed(0)}/día',
                  style: const TextStyle(
                      color: AppTheme.primaryColor,
                      fontSize: 12),
                ),
                trailing: _comboId == e.key
                    ? const Icon(Icons.check_circle,
                        color: AppTheme.primaryColor)
                    : null,
                onTap: () => setState(() {
                  _comboId    = e.key;
                  _equipoId   = null;
                  _equipoData = null;
                }),
              ),
            )),

            const SizedBox(height: 8),
            Row(children: [
              const Expanded(child: Divider()),
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 12),
                child: Text('o un equipo individual',
                    style: Theme.of(context)
                        .textTheme.bodySmall),
              ),
              const Expanded(child: Divider()),
            ]),
            const SizedBox(height: 8),

            // ── Equipos disponibles ───────────────────────
            if (_equipos.isEmpty)
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(12),
                  child: Text('Sin equipos disponibles',
                      style: TextStyle(
                          color: AppTheme.textSecondary)),
                ),
              )
            else
              ..._equipos.map((doc) {
                final d = doc.data() as Map<String, dynamic>;
                final p = d['precioPorDia'];
                final precio = p is int ? p.toDouble()
                    : p is double ? p
                    : double.tryParse('$p') ?? 0.0;
                return Card(
                  margin: const EdgeInsets.only(bottom: 6),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: BorderSide(
                      color: _equipoId == doc.id
                          ? AppTheme.primaryColor
                          : AppTheme.borderColor,
                      width: _equipoId == doc.id ? 1.5 : 0.5,
                    ),
                  ),
                  child: ListTile(
                    leading: Icon(Icons.inventory_2_outlined,
                        color: _equipoId == doc.id
                            ? AppTheme.primaryColor
                            : AppTheme.textSecondary),
                    title: Text(d['nombre'] ?? '',
                        style: TextStyle(
                          color: _equipoId == doc.id
                              ? AppTheme.primaryColor
                              : AppTheme.textPrimary,
                          fontSize: 13,
                        )),
                    subtitle: Text(
                      'S/.${precio.toStringAsFixed(0)}/día · '
                      '${d['cantidadDisponible']} disp.',
                      style: const TextStyle(fontSize: 12),
                    ),
                    trailing: _equipoId == doc.id
                        ? const Icon(Icons.check_circle,
                            color: AppTheme.primaryColor)
                        : null,
                    onTap: () => setState(() {
                      _equipoId   = doc.id;
                      _equipoData = d;
                      _comboId    = null;
                    }),
                  ),
                );
              }),

            const SizedBox(height: 16),

            // ── Datos del cliente ─────────────────────────
            Text('Datos del cliente',
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),

            TextField(
              controller: _nombreCtrl,
              textCapitalization: TextCapitalization.words,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Nombre completo *',
                prefixIcon: Icon(Icons.person_outline),
              ),
            ),
            const SizedBox(height: 8),

            TextField(
              controller: _telCtrl,
              keyboardType: TextInputType.phone,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Teléfono',
                prefixIcon: Icon(Icons.phone_outlined),
              ),
            ),
            const SizedBox(height: 8),

            // ← CAMPO EMAIL NUEVO
            TextField(
              controller: _emailCtrl,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Correo del cliente',
                hintText: 'cliente@correo.com',
                prefixIcon: Icon(Icons.email_outlined),
                helperText:
                    'Necesario para que el cliente vea su reserva',
              ),
            ),
            const SizedBox(height: 16),

            // ── Fechas ────────────────────────────────────
            Text('Fechas del rental',
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Row(children: [
              Expanded(child: OutlinedButton.icon(
                onPressed: () => _selFecha(true),
                icon: const Icon(Icons.calendar_today, size: 16),
                label: Text(_inicio == null
                    ? 'Fecha inicio'
                    : '${_inicio!.day}/${_inicio!.month}/${_inicio!.year}'),
              )),
              const SizedBox(width: 8),
              Expanded(child: OutlinedButton.icon(
                onPressed: () => _selFecha(false),
                icon: const Icon(Icons.calendar_today, size: 16),
                label: Text(_fin == null
                    ? 'Fecha fin'
                    : '${_fin!.day}/${_fin!.month}/${_fin!.year}'),
              )),
            ]),
            const SizedBox(height: 12),

            // ── Nota ─────────────────────────────────────
            TextField(
              controller: _notaCtrl,
              maxLines: 3,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(
                labelText: 'Detalles del evento (opcional)',
                prefixIcon: Icon(Icons.notes_outlined),
                hintText:
                    'Ej: Matrimonio 200 personas exterior...',
              ),
            ),
            const SizedBox(height: 16),

            // ── Resumen precio ────────────────────────────
            if (_dias > 0 && _precio > 0)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(children: [
                    _fila('Selección', _nombreItem),
                    const SizedBox(height: 6),
                    _fila('Precio/día',
                        'S/.${_precio.toStringAsFixed(0)}'),
                    const SizedBox(height: 6),
                    _fila('Días', '$_dias días'),
                    const Divider(height: 20),
                    _fila('Total',
                        'S/.${_total.toStringAsFixed(0)}',
                        grande: true),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppTheme.warningColor
                            .withOpacity(0.1),
                        borderRadius:
                            BorderRadius.circular(10),
                        border: Border.all(
                          color: AppTheme.warningColor
                              .withOpacity(0.3),
                        ),
                      ),
                      child: Row(children: [
                        const Icon(Icons.info_outline,
                            color: AppTheme.warningColor,
                            size: 16),
                        const SizedBox(width: 8),
                        Expanded(child: Text(
                          'Adelanto 50% para confirmar: '
                          'S/.${_adelanto.toStringAsFixed(0)}\n'
                          'El admin confirma en 24-48 horas.',
                          style: const TextStyle(
                            color: AppTheme.warningColor,
                            fontSize: 11,
                          ),
                        )),
                      ]),
                    ),
                  ]),
                ),
              ),

            const SizedBox(height: 20),

            // ── Botón confirmar ───────────────────────────
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _guardando ? null : _guardar,
                icon: _guardando
                    ? const SizedBox(
                        width: 18, height: 18,
                        child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: AppTheme.bgDark))
                    : const Icon(Icons.check_circle_outline),
                label: Text(_guardando
                    ? 'Guardando...'
                    : 'Solicitar reserva'),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _fila(String l, String v, {bool grande = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(l, style: Theme.of(context).textTheme.bodyMedium),
        Flexible(child: Text(v,
            textAlign: TextAlign.right,
            style: grande
                ? const TextStyle(
                    color: AppTheme.primaryColor,
                    fontSize: 20,
                    fontWeight: FontWeight.w600)
                : Theme.of(context).textTheme.titleMedium)),
      ],
    );
  }
}