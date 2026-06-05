import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';

class ClientesPage extends StatelessWidget {
  const ClientesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      appBar: AppBar(title: const Text('Clientes')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _dlgAgregar(context),
        backgroundColor: AppTheme.primaryColor,
        child: const Icon(Icons.add, color: AppTheme.bgDark),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('clientes')
            .orderBy('creadoEn', descending: true)
            .snapshots(),
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          final docs = snap.data?.docs ?? [];
          if (docs.isEmpty) {
            return Center(child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.people_outline,
                    size: 64, color: AppTheme.textSecondary),
                const SizedBox(height: 12),
                const Text('Sin clientes registrados',
                    style: TextStyle(color: AppTheme.textSecondary)),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: () => _dlgAgregar(context),
                  icon: const Icon(Icons.add),
                  label: const Text('Agregar cliente'),
                ),
              ],
            ));
          }
          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: docs.length,
            itemBuilder: (ctx, i) {
              final d = docs[i].data() as Map<String, dynamic>;
              return Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor:
                        AppTheme.primaryColor.withOpacity(0.2),
                    child: Text(
                      (d['nombre'] ?? 'C')[0].toUpperCase(),
                      style: const TextStyle(
                          color: AppTheme.primaryColor,
                          fontWeight: FontWeight.w600),
                    ),
                  ),
                  title: Text(d['nombre'] ?? '',
                      style: Theme.of(ctx).textTheme.titleMedium),
                  subtitle: Row(children: [
                    const Icon(Icons.phone_outlined,
                        size: 12, color: AppTheme.textSecondary),
                    const SizedBox(width: 4),
                    Text(d['telefono'] ?? '',
                        style: Theme.of(ctx).textTheme.bodySmall),
                  ]),
                  trailing: const Icon(Icons.chevron_right,
                      color: AppTheme.textSecondary),
                  onTap: () => context.go('/clientes/${docs[i].id}'),
                ),
              );
            },
          );
        },
      ),
    );
  }

  void _dlgAgregar(BuildContext pageContext) {
    final nombreCtrl   = TextEditingController();
    final telefonoCtrl = TextEditingController();
    final emailCtrl    = TextEditingController();
    final dniCtrl      = TextEditingController();
    final dirCtrl      = TextEditingController();

    showDialog(
      context: pageContext,
      barrierDismissible: false,
      builder: (dlgCtx) => AlertDialog(
        backgroundColor: AppTheme.bgCard,
        title: Row(children: [
          const Icon(Icons.person_add_outlined,
              color: AppTheme.primaryColor),
          const SizedBox(width: 8),
          const Text('Nuevo cliente'),
        ]),
        content: SingleChildScrollView(
          child: Column(mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nombreCtrl,
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'Nombre completo *',
                  prefixIcon: Icon(Icons.person_outline),
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: telefonoCtrl,
                keyboardType: TextInputType.phone,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'Teléfono *',
                  prefixIcon: Icon(Icons.phone_outlined),
                  hintText: '999 888 777',
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: emailCtrl,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'Correo electrónico',
                  prefixIcon: Icon(Icons.email_outlined),
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: dniCtrl,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'DNI',
                  prefixIcon: Icon(Icons.badge_outlined),
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: dirCtrl,
                textCapitalization: TextCapitalization.sentences,
                textInputAction: TextInputAction.done,
                decoration: const InputDecoration(
                  labelText: 'Dirección (opcional)',
                  prefixIcon: Icon(Icons.location_on_outlined),
                ),
              ),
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
                  telefonoCtrl.text.trim().isEmpty) {
                ScaffoldMessenger.of(pageContext).showSnackBar(
                  const SnackBar(
                    content: Text('Nombre y teléfono son requeridos'),
                    backgroundColor: AppTheme.errorColor,
                  ),
                );
                return;
              }
              try {
                await FirebaseFirestore.instance
                    .collection('clientes')
                    .add({
                  'nombre':    nombreCtrl.text.trim(),
                  'telefono':  telefonoCtrl.text.trim(),
                  'email':     emailCtrl.text.trim(),
                  'dni':       dniCtrl.text.trim(),
                  'direccion': dirCtrl.text.trim(),
                  'creadoEn':  DateTime.now().toIso8601String(),
                });
                // CERRAR DIÁLOGO PRIMERO
                if (dlgCtx.mounted) Navigator.of(dlgCtx).pop();
                // LUEGO mostrar mensaje
                if (pageContext.mounted) {
                  ScaffoldMessenger.of(pageContext).showSnackBar(
                    const SnackBar(
                      content: Text('✅ Cliente guardado'),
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
    );
  }
}