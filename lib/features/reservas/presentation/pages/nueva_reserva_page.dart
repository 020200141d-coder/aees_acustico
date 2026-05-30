// ============================================================================
//  lib/features/reservas/presentation/pages/nueva_reserva_page.dart
// ============================================================================
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';

class NuevaReservaPage extends StatefulWidget {
  final String? equipoId;
  final String? comboId;
  const NuevaReservaPage({super.key, this.equipoId, this.comboId});

  @override
  State<NuevaReservaPage> createState() => _NuevaReservaPageState();
}

class _NuevaReservaPageState extends State<NuevaReservaPage> {
  final _clienteCtrl = TextEditingController();
  DateTime? _fechaInicio;
  DateTime? _fechaFin;

  @override
  void dispose() {
    _clienteCtrl.dispose();
    super.dispose();
  }

  Future<void> _seleccionarFecha(bool esInicio) async {
    final fecha = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (fecha != null) {
      setState(() {
        if (esInicio) _fechaInicio = fecha;
        else          _fechaFin    = fecha;
      });
    }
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
            if (widget.comboId != null)
              Card(
                child: ListTile(
                  leading: const Icon(Icons.star,
                      color: AppTheme.primaryColor),
                  title: const Text('Combo Fiesta Grande'),
                  subtitle: Text('ID: ${widget.comboId}'),
                ),
              ),
            if (widget.equipoId != null)
              Card(
                child: ListTile(
                  leading: const Icon(Icons.inventory_2_outlined,
                      color: AppTheme.primaryColor),
                  title: const Text('Equipo seleccionado'),
                  subtitle: Text('ID: ${widget.equipoId}'),
                ),
              ),
            const SizedBox(height: 16),
            Text('Datos del cliente',
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            TextField(
              controller: _clienteCtrl,
              decoration: const InputDecoration(
                labelText: 'Nombre del cliente',
                prefixIcon: Icon(Icons.person_outline),
              ),
            ),
            const SizedBox(height: 16),
            Text('Fechas de rental',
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
                      : '${_fechaInicio!.day}/${_fechaInicio!.month}'),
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
                      : '${_fechaFin!.day}/${_fechaFin!.month}'),
                ),
              ),
            ]),
            const SizedBox(height: 24),
            if (_fechaInicio != null && _fechaFin != null)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Total estimado',
                          style: Theme.of(context)
                              .textTheme.titleMedium),
                      Text(
                        'S/.${(920 * _fechaFin!.difference(_fechaInicio!).inDays).toStringAsFixed(0)}',
                        style: const TextStyle(
                            color: AppTheme.primaryColor,
                            fontSize: 18,
                            fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
              ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Reserva creada exitosamente'),
                      backgroundColor: AppTheme.successColor,
                    ),
                  );
                  context.go('/reservas');
                },
                icon: const Icon(Icons.check_circle_outline),
                label: const Text('Confirmar reserva'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}