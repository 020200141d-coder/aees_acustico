import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';

// Precios de combos hardcodeados como respaldo
const _preciosCombos = {
  'combo_basico_50':    180.0,
  'combo_matrimonio':   550.0,
  'combo_corporativo':  420.0,
  'combo_fiesta_grande':920.0,
  'combo_produccion':  1800.0,
};

const _nombresCombos = {
  'combo_basico_50':    'Combo Básico',
  'combo_matrimonio':   'Combo Matrimonio',
  'combo_corporativo':  'Combo Corporativo',
  'combo_fiesta_grande':'Combo Fiesta Grande',
  'combo_produccion':   'Combo Producción',
};

class NuevaReservaPage extends StatefulWidget {
  final String? equipoId;
  final String? comboId;
  const NuevaReservaPage({super.key, this.equipoId, this.comboId});

  @override
  State<NuevaReservaPage> createState() => _NuevaReservaPageState();
}

class _NuevaReservaPageState extends State<NuevaReservaPage> {
  final _clienteNombreCtrl = TextEditingController();
  final _clienteTelCtrl    = TextEditingController();
  final _notaCtrl          = TextEditingController();
  DateTime? _fechaInicio;
  DateTime? _fechaFin;
  bool _guardando = false;
  Map<String, dynamic>? _equipoData;

  @override
  void initState() {
    super.initState();
    if (widget.equipoId != null && widget.equipoId!.isNotEmpty) {
      _cargarEquipo();
    }
  }

  Future<void> _cargarEquipo() async {
    try {
      final doc = await FirebaseFirestore.instance
          .collection('equipos')
          .doc(widget.equipoId)
          .get();
      if (doc.exists && mounted) {
        setState(() => _equipoData = doc.data());
      }
    } catch (_) {}
  }

  // Precio según si viene de equipo o combo
  double get _precioPorDia {
    // Si viene de equipo
    if (_equipoData != null) {
      final p = _equipoData!['precioPorDia'];
      if (p is int)    return p.toDouble();
      if (p is double) return p;
      if (p is String) return double.tryParse(p) ?? 0.0;
    }
    // Si viene de combo
    if (widget.comboId != null && widget.comboId!.isNotEmpty) {
      return _preciosCombos[widget.comboId] ?? 0.0;
    }
    return 0.0;
  }

  String get _nombreItem {
    if (_equipoData != null) return _equipoData!['nombre'] ?? '';
    if (widget.comboId != null && widget.comboId!.isNotEmpty) {
      return _nombresCombos[widget.comboId] ?? widget.comboId!;
    }
    return '';
  }

  int get _dias {
    if (_fechaInicio == null || _fechaFin == null) return 0;
    final d = _fechaFin!.difference(_fechaInicio!).inDays;
    return d < 1 ? 1 : d;
  }

  double get _total => _precioPorDia * _dias;

  Future<void> _seleccionarFecha(bool esInicio) async {
    final hoy = DateTime.now();
    final fecha = await showDatePicker(
      context: context,
      initialDate: esInicio ? hoy : (_fechaInicio ?? hoy),
      firstDate: hoy,
      lastDate: hoy.add(const Duration(days: 365)),
    );
    if (fecha != null && mounted) {
      setState(() {
        if (esInicio) {
          _fechaInicio = fecha;
          if (_fechaFin != null && _fechaFin!.isBefore(fecha)) {
            _fechaFin = null;
          }
        } else {
          _fechaFin = fecha;
        }
      });
    }
  }

  Future<void> _crearReserva() async {
    // Validaciones
    if (_clienteNombreCtrl.text.trim().isEmpty) {
      _msg('Ingresa el nombre del cliente', error: true);
      return;
    }
    if (_fechaInicio == null || _fechaFin == null) {
      _msg('Selecciona las fechas de inicio y fin', error: true);
      return;
    }
    if (_precioPorDia <= 0) {
      _msg('No se pudo obtener el precio. Verifica el equipo o combo', error: true);
      return;
    }

    setState(() => _guardando = true);

    try {
      final docRef = await FirebaseFirestore.instance
          .collection('reservas')
          .add({
        'clienteNombre': _clienteNombreCtrl.text.trim(),
        'clienteTel':    _clienteTelCtrl.text.trim(),
        'equipoId':      widget.equipoId ?? '',
        'equipoNombre':  _nombreItem,
        'comboId':       widget.comboId ?? '',
        'fechaInicio':   _fechaInicio!.toIso8601String(),
        'fechaFin':      _fechaFin!.toIso8601String(),
        'dias':          _dias,
        'precioPorDia':  _precioPorDia,
        'total':         _total,
        'estado':        'pendiente',
        'nota':          _notaCtrl.text.trim(),
        'creadoEn':      DateTime.now().toIso8601String(),
      });

      // Actualizar disponibilidad si viene de equipo
      if (widget.equipoId != null &&
          widget.equipoId!.isNotEmpty &&
          _equipoData != null) {
        final disp = (_equipoData!['cantidadDisponible'] ?? 1);
        final dispInt = disp is int ? disp : (disp as num).toInt();
        final nueva = (dispInt - 1).clamp(0, 999);
        await FirebaseFirestore.instance
            .collection('equipos')
            .doc(widget.equipoId)
            .update({
          'cantidadDisponible': nueva,
          'estado': nueva <= 0 ? 'reservado' : 'disponible',
          'fechaLibreDesde': _fechaFin!.toIso8601String(),
        });
      }

      // Limpiar formulario
      _clienteNombreCtrl.clear();
      _clienteTelCtrl.clear();
      _notaCtrl.clear();

      if (mounted) {
        // Mensaje de éxito
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              '✅ Reserva #${docRef.id.substring(0, 6).toUpperCase()} creada — Total: S/.${_total.toStringAsFixed(0)}',
            ),
            backgroundColor: AppTheme.successColor,
            duration: const Duration(seconds: 4),
          ),
        );
        // Navegar a reservas
        context.go('/reservas');
      }
    } catch (e) {
      _msg('Error al guardar: $e', error: true);
    } finally {
      if (mounted) setState(() => _guardando = false);
    }
  }

  void _msg(String texto, {bool error = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(texto),
      backgroundColor:
          error ? AppTheme.errorColor : AppTheme.successColor,
      duration: const Duration(seconds: 3),
    ));
  }

  @override
  void dispose() {
    _clienteNombreCtrl.dispose();
    _clienteTelCtrl.dispose();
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
            // Equipo o combo
            if (_nombreItem.isNotEmpty)
              Card(
                child: ListTile(
                  leading: Icon(
                    widget.comboId != null &&
                            widget.comboId!.isNotEmpty
                        ? Icons.star
                        : Icons.inventory_2_outlined,
                    color: AppTheme.primaryColor,
                  ),
                  title: Text(_nombreItem,
                      style: Theme.of(context)
                          .textTheme.titleMedium),
                  subtitle: Text(
                    'S/.${_precioPorDia.toStringAsFixed(0)}/día',
                    style: const TextStyle(
                        color: AppTheme.primaryColor,
                        fontWeight: FontWeight.w600),
                  ),
                ),
              ),

            const SizedBox(height: 16),
            Text('Datos del cliente',
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),

            TextField(
              controller: _clienteNombreCtrl,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: 'Nombre completo *',
                prefixIcon: Icon(Icons.person_outline),
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _clienteTelCtrl,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: 'Teléfono',
                prefixIcon: Icon(Icons.phone_outlined),
              ),
            ),
            const SizedBox(height: 16),

            Text('Fechas del rental',
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),

            Row(children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _seleccionarFecha(true),
                  icon: const Icon(Icons.calendar_today,
                      size: 16),
                  label: Text(_fechaInicio == null
                      ? 'Fecha inicio'
                      : '${_fechaInicio!.day}/${_fechaInicio!.month}/${_fechaInicio!.year}'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _seleccionarFecha(false),
                  icon: const Icon(Icons.calendar_today,
                      size: 16),
                  label: Text(_fechaFin == null
                      ? 'Fecha fin'
                      : '${_fechaFin!.day}/${_fechaFin!.month}/${_fechaFin!.year}'),
                ),
              ),
            ]),
            const SizedBox(height: 12),

            TextField(
              controller: _notaCtrl,
              maxLines: 2,
              decoration: const InputDecoration(
                labelText: 'Nota del evento (opcional)',
                prefixIcon: Icon(Icons.note_outlined),
                hintText: 'Ej: Concierto 200 personas, exterior',
              ),
            ),
            const SizedBox(height: 16),

            // Resumen del total
            if (_dias > 0)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(children: [
                    _FilaTotal('Precio/día',
                        'S/.${_precioPorDia.toStringAsFixed(0)}'),
                    const SizedBox(height: 6),
                    _FilaTotal('Días', '$_dias'),
                    const Divider(height: 20),
                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Total estimado',
                            style: Theme.of(context)
                                .textTheme.titleMedium),
                        Text(
                          'S/.${_total.toStringAsFixed(0)}',
                          style: const TextStyle(
                            color: AppTheme.primaryColor,
                            fontSize: 22,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ]),
                ),
              ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _guardando ? null : _crearReserva,
                icon: _guardando
                    ? const SizedBox(
                        width: 18, height: 18,
                        child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: AppTheme.bgDark))
                    : const Icon(Icons.check_circle_outline),
                label: Text(_guardando
                    ? 'Guardando...'
                    : 'Confirmar reserva'),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

class _FilaTotal extends StatelessWidget {
  final String label, valor;
  const _FilaTotal(this.label, this.valor);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: Theme.of(context).textTheme.bodyMedium),
        Text(valor,
            style: Theme.of(context).textTheme.titleMedium),
      ],
    );
  }
}