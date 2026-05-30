import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';
class ReservasPage extends StatelessWidget {
  const ReservasPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppTheme.bgDark,
    appBar: AppBar(title: const Text('Reservas')),
    floatingActionButton: FloatingActionButton.extended(
      onPressed: () => context.go('/reservas/nueva'),
      backgroundColor: AppTheme.primaryColor,
      icon: const Icon(Icons.add, color: AppTheme.bgDark),
      label: const Text('Nueva', style: TextStyle(color: AppTheme.bgDark)),
    ),
    body: const Center(child: Text('Lista de reservas')),
  );
}