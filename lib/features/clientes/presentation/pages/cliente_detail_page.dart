import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
class ClienteDetailPage extends StatelessWidget {
  final String clienteId;
  const ClienteDetailPage({super.key, required this.clienteId});
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppTheme.bgDark,
    appBar: AppBar(title: const Text('Cliente')),
    body: Center(child: Text('ID: $clienteId')),
  );
}