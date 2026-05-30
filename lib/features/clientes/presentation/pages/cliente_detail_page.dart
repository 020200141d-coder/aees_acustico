// ============================================================================
//  lib/features/clientes/presentation/pages/cliente_detail_page.dart
// ============================================================================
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
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 36,
                    backgroundColor:
                        AppTheme.primaryColor.withOpacity(0.2),
                    child: const Text('J',
                        style: TextStyle(
                            color: AppTheme.primaryColor,
                            fontSize: 28,
                            fontWeight: FontWeight.w600)),
                  ),
                  const SizedBox(height: 12),
                  Text('Juan Pérez',
                      style:
                          Theme.of(context).textTheme.titleLarge),
                  Text('ID: $clienteId',
                      style:
                          Theme.of(context).textTheme.bodySmall),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.phone_outlined,
                      color: AppTheme.primaryColor),
                  title: const Text('999 888 777'),
                  subtitle: const Text('Teléfono'),
                ),
                ListTile(
                  leading: const Icon(Icons.email_outlined,
                      color: AppTheme.primaryColor),
                  title: const Text('juan@email.com'),
                  subtitle: const Text('Correo'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Text('Historial de reservas',
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Card(
            child: ListTile(
              leading: const Icon(Icons.calendar_today,
                  color: AppTheme.primaryColor),
              title: const Text('Combo Fiesta Grande'),
              subtitle: const Text('23 may → 25 may'),
              trailing: const Text('S/.1,840',
                  style: TextStyle(
                      color: AppTheme.primaryColor,
                      fontWeight: FontWeight.w600)),
            ),
          ),
        ],
      ),
    );
  }
}