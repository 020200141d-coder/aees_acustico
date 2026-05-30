import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
class ClientesPage extends StatelessWidget {
  const ClientesPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppTheme.bgDark,
    appBar: AppBar(title: const Text('Clientes')),
    body: const Center(child: Text('Lista de clientes')),
  );
}