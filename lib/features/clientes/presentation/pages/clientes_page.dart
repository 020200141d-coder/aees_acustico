import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';

class ClientesPage extends StatefulWidget {
  const ClientesPage({super.key});
  @override
  State<ClientesPage> createState() => _ClientesPageState();
}

class _ClientesPageState extends State<ClientesPage> {
  void _abrirDialogo() {
    final nCtrl   = TextEditingController();
    final telCtrl = TextEditingController();
    final emCtrl  = TextEditingController();
    final dniCtrl = TextEditingController();
    final dirCtrl = TextEditingController();
    bool saving   = false;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDlg) => AlertDialog(
          backgroundColor: AppTheme.bgCard,
          title: Row(children: [
            const Icon(Icons.person_add_outlined,
                color: AppTheme.primaryColor),
            const SizedBox(width: 8),
            const Text('Nuevo cliente'),
          ]),
          content: SizedBox(
            width: double.maxFinite,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _campo(nCtrl, 'Nombre completo *',
                      Icons.person_outline,
                      caps: TextCapitalization.words),
                  const SizedBox(height: 8),
                  _campo(telCtrl, 'Teléfono *',
                      Icons.phone_outlined,
                      tipo: TextInputType.phone),
                  const SizedBox(height: 8),
                  _campo(emCtrl, 'Correo electrónico',
                      Icons.email_outlined,
                      tipo: TextInputType.emailAddress),
                  const SizedBox(height: 8),
                  _campo(dniCtrl, 'DNI',
                      Icons.badge_outlined,
                      tipo: TextInputType.number),
                  const SizedBox(height: 8),
                  _campo(dirCtrl, 'Dirección',
                      Icons.location_on_outlined,
                      caps: TextCapitalization.sentences),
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
                      if (nCtrl.text.trim().isEmpty ||
                          telCtrl.text.trim().isEmpty) {
                        ScaffoldMessenger.of(context)
                            .showSnackBar(const SnackBar(
                          content: Text(
                              'Nombre y teléfono requeridos'),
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
                        await FirebaseFirestore.instance
                            .collection('clientes')
                            .add({
                          'nombre':
                              nCtrl.text.trim(),
                          'telefono':
                              telCtrl.text.trim(),
                          'email':
                              emCtrl.text.trim(),
                          'dni':
                              dniCtrl.text.trim(),
                          'direccion':
                              dirCtrl.text.trim(),
                          'creadoEn': DateTime.now()
                              .toIso8601String(),
                        });

                        nav.pop();
                        scaffold.showSnackBar(
                            const SnackBar(
                          content:
                              Text('✅ Cliente guardado'),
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
      appBar: AppBar(title: const Text('Clientes')),
      floatingActionButton: FloatingActionButton(
        onPressed: _abrirDialogo,
        backgroundColor: AppTheme.primaryColor,
        child: const Icon(Icons.add,
            color: AppTheme.bgDark),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('clientes')
            .orderBy('creadoEn', descending: true)
            .snapshots(),
        builder: (context, snap) {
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
                  const Icon(Icons.people_outline,
                      size: 64,
                      color: AppTheme.textSecondary),
                  const SizedBox(height: 12),
                  const Text(
                      'Sin clientes registrados',
                      style: TextStyle(
                          color:
                              AppTheme.textSecondary)),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: _abrirDialogo,
                    icon: const Icon(Icons.add),
                    label:
                        const Text('Agregar cliente'),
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
              return Card(
                margin:
                    const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: AppTheme
                        .primaryColor
                        .withOpacity(0.2),
                    child: Text(
                      (d['nombre'] ?? 'C')[0]
                          .toUpperCase(),
                      style: const TextStyle(
                        color: AppTheme.primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  title: Text(d['nombre'] ?? '',
                      style: Theme.of(ctx)
                          .textTheme.titleMedium),
                  subtitle: Text(
                    '${d['telefono'] ?? ''}'
                    '${d['email'] != null && (d['email'] as String).isNotEmpty ? ' · ${d['email']}' : ''}',
                    style: Theme.of(ctx)
                        .textTheme.bodySmall,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: const Icon(
                      Icons.chevron_right,
                      color: AppTheme.textSecondary),
                  onTap: () => context
                      .go('/clientes/${docs[i].id}'),
                ),
              );
            },
          );
        },
      ),
    );
  }
}