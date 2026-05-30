import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
class ComboDetailPage extends StatelessWidget {
  final String comboId;
  const ComboDetailPage({super.key, required this.comboId});
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppTheme.bgDark,
    appBar: AppBar(title: const Text('Detalle combo')),
    body: Center(child: Text('Combo: $comboId')),
  );
}