import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
class CombosPage extends StatelessWidget {
  const CombosPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppTheme.bgDark,
    appBar: AppBar(title: const Text('Combos')),
    body: const Center(child: Text('Configura tu evento')),
  );
}