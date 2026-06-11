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
  final _cats = [
    'Todos','Audio','Iluminación',
    'Video','Eléctrico','Estructura'
  ];

  void _abrirDialogo() {
    final nombreCtrl   = TextEditingController();
    final descCtrl     = TextEditingController();
    final precioCtrl   = TextEditingController();
    final cantCtrl     = TextEditingController();
    final marcaCtrl    = TextEditingController();
    final modeloCtrl   = TextEditingController();
    final potenciaCtrl = TextEditingController();
    String cat  = 'Audio';
    bool saving = false;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDlg) => AlertDialog(
          backgroundColor: AppTheme.bgCard,
          title: Row(children: [
            const Icon(Icons.inventory_2_outlined,
                color: AppTheme.primaryColor),
            const SizedBox(width: 8),
            const Text('Agregar equipo'),
          ]),
          content: SizedBox(
            width: double.maxFinite,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _campo(nombreCtrl, 'Nombre *',
                      Icons.inventory_2_outlined,
                      caps: TextCapitalization.words),
                  const SizedBox(height: 8),
                  _campo(descCtrl, 'Descripción',
                      Icons.description_outlined,
                      caps: TextCapitalization.sentences),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    value: cat,
                    dropdownColor: AppTheme.bgCard,
                    decoration: const InputDecoration(
                      labelText: 'Categoría',
                      prefixIcon:
                          Icon(Icons.category_outlined)),
                    items: [
                      'Audio','Iluminación','Video',
                      'Eléctrico','Estructura'
                    ].map((c) => DropdownMenuItem(
                            value: c,
                            child: Text(c)))
                        .toList(),
                    onChanged: (v) =>
                        setDlg(() => cat = v!),
                  ),
                  const SizedBox(height: 8),
                  _campo(precioCtrl, 'Precio/día S/. *',
                      Icons.attach_money,
                      tipo: const TextInputType
                          .numberWithOptions(
                              decimal: true)),
                  const SizedBox(height: 8),
                  _campo(cantCtrl, 'Cantidad *',
                      Icons.numbers,
                      tipo: TextInputType.number),
                  const SizedBox(height: 8),
                  _campo(marcaCtrl, 'Marca',
                      Icons.branding_watermark_outlined),
                  const SizedBox(height: 8),
                  _campo(modeloCtrl, 'Modelo',
                      Icons.info_outline),
                  const SizedBox(height: 8),
                  _campo(potenciaCtrl, 'Potencia (W)',
                      Icons.bolt,
                      tipo: TextInputType.number),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: saving
                  ? null
                  : () => Navigator.of(ctx).pop(),
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: saving
                  ? null
                  : () async {
                      if (nombreCtrl.text.trim().isEmpty ||
                          precioCtrl.text.trim().isEmpty ||
                          cantCtrl.text.trim().isEmpty) {
                        ScaffoldMessenger.of(context)
                            .showSnackBar(const SnackBar(
                          content: Text(
                              'Nombre, precio y cantidad son requeridos'),
                          backgroundColor:
                              AppTheme.errorColor,
                        ));
                        return;
                      }
                      setDlg(() => saving = true);

                      // Capturar ANTES del await
                      final nav =
                          Navigator.of(ctx);
                      final scaffold =
                          ScaffoldMessenger.of(context);

                      try {
                        final cant = int.tryParse(
                                cantCtrl.text.trim()) ??
                            1;
                        final precio = double.tryParse(
                                precioCtrl.text.trim()) ??
                            0.0;

                        await FirebaseFirestore.instance
                            .collection('equipos')
                            .add({
                          'nombre':
                              nombreCtrl.text.trim(),
                          'descripcion':
                              descCtrl.text.trim(),
                          'categoria':    cat,
                          'precioPorDia': precio,
                          'cantidadTotal':      cant,
                          'cantidadDisponible': cant,
                          'estado':       'disponible',
                          'marca':
                              marcaCtrl.text.trim(),
                          'modelo':
                              modeloCtrl.text.trim(),
                          'potenciaWatts': potenciaCtrl
                                  .text
                                  .trim()
                                  .isEmpty
                              ? null
                              : double.tryParse(
                                  potenciaCtrl.text
                                      .trim()),
                          'fotoUrl':  '',
                          'creadoEn': DateTime.now()
                              .toIso8601String(),
                        });

                        nav.pop();
                        scaffold.showSnackBar(
                            const SnackBar(
                          content:
                              Text('✅ Equipo guardado'),
                          backgroundColor:
                              AppTheme.successColor,
                        ));
                      } catch (e) {
                        setDlg(() => saving = false);
                        scaffold.showSnackBar(SnackBar(
                          content: Text('Error: $e'),
                          backgroundColor:
                              AppTheme.errorColor,
                        ));
                      }
                    },
              child: saving
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppTheme.bgDark))
                  : const Text('Guardar'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _campo(
    TextEditingController ctrl,
    String label,
    IconData icono, {
    TextInputType tipo = TextInputType.text,
    TextCapitalization caps = TextCapitalization.none,
  }) {
    return TextField(
      controller: ctrl,
      keyboardType: tipo,
      textCapitalization: caps,
      textInputAction: TextInputAction.next,
      decoration: InputDecoration(
          labelText: label, prefixIcon: Icon(icono)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      appBar: AppBar(
        title: const Text('Equipos'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => context.canPop()
              ? context.pop()
              : context.go('/home'),
        ),
        actions: [
          IconButton(
              icon: const Icon(Icons.add),
              onPressed: _abrirDialogo),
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
            padding: const EdgeInsets.symmetric(
                horizontal: 12),
            children: _cats.map((c) {
              final sel = c == _cat;
              return GestureDetector(
                onTap: () =>
                    setState(() => _cat = c),
                child: Container(
                  margin:
                      const EdgeInsets.only(right: 8),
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
                  child: Text(c,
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
        const SizedBox(height: 8),
        Expanded(
          child: StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance
                .collection('equipos')
                .orderBy('creadoEn', descending: true)
                .snapshots(),
            builder: (ctx, snap) {
              if (snap.connectionState ==
                  ConnectionState.waiting) {
                return const Center(
                    child: CircularProgressIndicator());
              }
              var docs = snap.data?.docs ?? [];
              if (_cat != 'Todos') {
                docs = docs.where((d) {
                  final data =
                      d.data() as Map<String, dynamic>;
                  return data['categoria'] == _cat;
                }).toList();
              }
              if (_busqueda.isNotEmpty) {
                docs = docs.where((d) {
                  final data =
                      d.data() as Map<String, dynamic>;
                  return (data['nombre'] ?? '')
                      .toString()
                      .toLowerCase()
                      .contains(_busqueda);
                }).toList();
              }
              if (docs.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment:
                        MainAxisAlignment.center,
                    children: [
                      const Icon(
                          Icons.inventory_2_outlined,
                          size: 64,
                          color: AppTheme.textSecondary),
                      const SizedBox(height: 12),
                      const Text(
                          'Sin equipos registrados',
                          style: TextStyle(
                              color: AppTheme
                                  .textSecondary)),
                      const SizedBox(height: 16),
                      ElevatedButton.icon(
                        onPressed: _abrirDialogo,
                        icon: const Icon(Icons.add),
                        label: const Text(
                            'Agregar equipo'),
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
                  final id   = docs[i].id;
                  final disp =
                      d['cantidadDisponible'] ?? 0;
                  final tot = d['cantidadTotal'] ?? 0;
                  final p   = d['precioPorDia'];
                  final precio = p is int
                      ? p.toDouble()
                      : p is double
                          ? p
                          : double.tryParse('$p') ??
                              0.0;
                  final color = disp == 0
                      ? AppTheme.errorColor
                      : disp < tot
                          ? AppTheme.warningColor
                          : AppTheme.successColor;
                  return Card(
                    margin: const EdgeInsets.only(
                        bottom: 8),
                    child: ListTile(
                      leading: CircleAvatar(
                          radius: 6,
                          backgroundColor: color),
                      title: Text(d['nombre'] ?? '',
                          style: Theme.of(ctx)
                              .textTheme.titleMedium),
                      subtitle: Text(
                        disp == 0 &&
                                d['fechaLibreDesde'] !=
                                    null
                            ? 'Libre: ${(d['fechaLibreDesde'] as String).substring(0, 10)}'
                            : '$disp/$tot disp. · ${d['categoria'] ?? ''}',
                        style: Theme.of(ctx)
                            .textTheme.bodySmall,
                      ),
                      trailing: Text(
                        'S/.${precio.toStringAsFixed(0)}/d',
                        style: const TextStyle(
                          color: AppTheme.primaryColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      onTap: () =>
                          context.go('/equipos/$id'),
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