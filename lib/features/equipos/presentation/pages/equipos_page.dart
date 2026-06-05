import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';

class EquiposPage extends StatefulWidget {
  const EquiposPage({super.key});
  @override
  State<EquiposPage> createState() => _EquiposPageState();
}

class _EquiposPageState extends State<EquiposPage> {
  String _cat      = 'Todos';
  String _busqueda = '';

  final _categorias = [
    'Todos','Audio','Iluminación','Video','Eléctrico','Estructura'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      appBar: AppBar(
        title: const Text('Equipos'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => context.canPop()
              ? context.pop() : context.go('/home'),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _dlgAgregar(context),
          ),
        ],
      ),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: TextField(
            onChanged: (v) =>
                setState(() => _busqueda = v.toLowerCase()),
            decoration: const InputDecoration(
              hintText: 'Buscar equipo...',
              prefixIcon: Icon(Icons.search),
            ),
          ),
        ),
        SizedBox(
          height: 40,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            children: _categorias.map((c) {
              final sel = c == _cat;
              return GestureDetector(
                onTap: () => setState(() => _cat = c),
                child: Container(
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 14, vertical: 4),
                  decoration: BoxDecoration(
                    color: sel
                        ? AppTheme.primaryColor.withOpacity(0.2)
                        : AppTheme.bgCard,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: sel ? AppTheme.primaryColor
                          : AppTheme.borderColor, width: 0.5),
                  ),
                  child: Text(c, style: TextStyle(
                    color: sel ? AppTheme.primaryColor
                        : AppTheme.textSecondary, fontSize: 12)),
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance
                .collection('equipos')
                .orderBy('creadoEn', descending: true)
                .snapshots(),
            builder: (context, snap) {
              if (snap.connectionState == ConnectionState.waiting) {
                return const Center(
                    child: CircularProgressIndicator());
              }
              var docs = snap.data?.docs ?? [];
              if (_cat != 'Todos') {
                docs = docs.where((d) {
                  final data = d.data() as Map<String, dynamic>;
                  return data['categoria'] == _cat;
                }).toList();
              }
              if (_busqueda.isNotEmpty) {
                docs = docs.where((d) {
                  final data = d.data() as Map<String, dynamic>;
                  return (data['nombre'] ?? '')
                      .toString().toLowerCase()
                      .contains(_busqueda);
                }).toList();
              }
              if (docs.isEmpty) {
                return Center(child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.inventory_2_outlined,
                        size: 64, color: AppTheme.textSecondary),
                    const SizedBox(height: 12),
                    const Text('Sin equipos',
                        style: TextStyle(
                            color: AppTheme.textSecondary)),
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: () => _dlgAgregar(context),
                      icon: const Icon(Icons.add),
                      label: const Text('Agregar equipo'),
                    ),
                  ],
                ));
              }
              return ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: docs.length,
                itemBuilder: (ctx, i) {
                  final d = docs[i].data() as Map<String, dynamic>;
                  final id   = docs[i].id;
                  final disp = (d['cantidadDisponible'] ?? 0) as int;
                  final tot  = (d['cantidadTotal'] ?? 0) as int;
                  final p    = d['precioPorDia'];
                  final precio = p is int ? p.toDouble()
                      : p is double ? p
                      : double.tryParse('$p') ?? 0.0;
                  final color = disp == 0
                      ? AppTheme.errorColor
                      : disp < tot
                          ? AppTheme.warningColor
                          : AppTheme.successColor;
                  return Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      leading: CircleAvatar(
                          radius: 6, backgroundColor: color),
                      title: Text(d['nombre'] ?? '',
                          style: Theme.of(ctx)
                              .textTheme.titleMedium),
                      subtitle: Text(
                        disp == 0 && d['fechaLibreDesde'] != null
                            ? 'Libre: ${d['fechaLibreDesde'].toString().substring(0, 10)}'
                            : '$disp/$tot disp. · ${d['categoria'] ?? ''}',
                        style: Theme.of(ctx).textTheme.bodySmall),
                      trailing: Text(
                        'S/.${precio.toStringAsFixed(0)}/d',
                        style: const TextStyle(
                            color: AppTheme.primaryColor,
                            fontWeight: FontWeight.w600)),
                      onTap: () => context.go('/equipos/$id'),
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

  void _dlgAgregar(BuildContext pageContext) {
    final nombreCtrl   = TextEditingController();
    final precioCtrl   = TextEditingController();
    final cantidadCtrl = TextEditingController();
    final marcaCtrl    = TextEditingController();
    final modeloCtrl   = TextEditingController();
    final potenciaCtrl = TextEditingController();
    String cat = 'Audio';

    showDialog(
      context: pageContext,
      barrierDismissible: false,
      builder: (dlgCtx) => StatefulBuilder(
        builder: (dlgCtx, setDlg) => AlertDialog(
          backgroundColor: AppTheme.bgCard,
          title: Row(children: [
            const Icon(Icons.inventory_2_outlined,
                color: AppTheme.primaryColor),
            const SizedBox(width: 8),
            const Text('Agregar equipo'),
          ]),
          content: SingleChildScrollView(
            child: Column(mainAxisSize: MainAxisSize.min,
              children: [
                _Campo(ctrl: nombreCtrl,
                    label: 'Nombre del equipo *',
                    icono: Icons.inventory_2_outlined,
                    caps: TextCapitalization.words),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  value: cat,
                  dropdownColor: AppTheme.bgCard,
                  decoration: const InputDecoration(
                      labelText: 'Categoría',
                      prefixIcon: Icon(Icons.category_outlined)),
                  items: ['Audio','Iluminación','Video',
                      'Eléctrico','Estructura']
                      .map((c) => DropdownMenuItem(
                          value: c, child: Text(c)))
                      .toList(),
                  onChanged: (v) => setDlg(() => cat = v!),
                ),
                const SizedBox(height: 8),
                _Campo(ctrl: precioCtrl,
                    label: 'Precio por día S/. *',
                    icono: Icons.attach_money,
                    tipo: TextInputType.number),
                const SizedBox(height: 8),
                _Campo(ctrl: cantidadCtrl,
                    label: 'Cantidad *',
                    icono: Icons.numbers,
                    tipo: TextInputType.number),
                const SizedBox(height: 8),
                _Campo(ctrl: marcaCtrl,
                    label: 'Marca',
                    icono: Icons.branding_watermark_outlined),
                const SizedBox(height: 8),
                _Campo(ctrl: modeloCtrl,
                    label: 'Modelo',
                    icono: Icons.info_outline),
                const SizedBox(height: 8),
                _Campo(ctrl: potenciaCtrl,
                    label: 'Potencia en Watts (opcional)',
                    icono: Icons.bolt,
                    tipo: TextInputType.number),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dlgCtx).pop(),
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () async {
                if (nombreCtrl.text.trim().isEmpty ||
                    precioCtrl.text.trim().isEmpty ||
                    cantidadCtrl.text.trim().isEmpty) {
                  ScaffoldMessenger.of(pageContext).showSnackBar(
                    const SnackBar(
                      content: Text('Completa los campos requeridos *'),
                      backgroundColor: AppTheme.errorColor,
                    ),
                  );
                  return;
                }
                final cantidad = int.tryParse(
                    cantidadCtrl.text.trim()) ?? 1;
                final precio   = double.tryParse(
                    precioCtrl.text.trim()) ?? 0.0;
                try {
                  await FirebaseFirestore.instance
                      .collection('equipos')
                      .add({
                    'nombre':             nombreCtrl.text.trim(),
                    'categoria':          cat,
                    'precioPorDia':       precio,
                    'cantidadTotal':      cantidad,
                    'cantidadDisponible': cantidad,
                    'estado':             'disponible',
                    'marca':              marcaCtrl.text.trim(),
                    'modelo':             modeloCtrl.text.trim(),
                    'potenciaWatts': potenciaCtrl.text.trim().isEmpty
                        ? null
                        : double.tryParse(potenciaCtrl.text.trim()),
                    'creadoEn': DateTime.now().toIso8601String(),
                  });
                  // CERRAR DIÁLOGO PRIMERO
                  if (dlgCtx.mounted) {
                    Navigator.of(dlgCtx).pop();
                  }
                  // LUEGO mostrar mensaje
                  if (pageContext.mounted) {
                    ScaffoldMessenger.of(pageContext).showSnackBar(
                      const SnackBar(
                        content: Text('✅ Equipo guardado'),
                        backgroundColor: AppTheme.successColor,
                      ),
                    );
                  }
                } catch (e) {
                  if (pageContext.mounted) {
                    ScaffoldMessenger.of(pageContext).showSnackBar(
                      SnackBar(
                        content: Text('Error: $e'),
                        backgroundColor: AppTheme.errorColor,
                      ),
                    );
                  }
                }
              },
              child: const Text('Guardar'),
            ),
          ],
        ),
      ),
    );
  }
}

// Widget auxiliar para campos del formulario
class _Campo extends StatelessWidget {
  final TextEditingController ctrl;
  final String label;
  final IconData icono;
  final TextInputType tipo;
  final TextCapitalization caps;

  const _Campo({
    required this.ctrl,
    required this.label,
    required this.icono,
    this.tipo = TextInputType.text,
    this.caps = TextCapitalization.none,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: ctrl,
      keyboardType: tipo,
      textCapitalization: caps,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icono),
      ),
    );
  }
}