// ============================================================================
//  lib/features/equipos/presentation/pages/equipo_detail_page.dart
// ============================================================================
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';

class EquipoDetailPage extends StatelessWidget {
  final String equipoId;
  const EquipoDetailPage({super.key, required this.equipoId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      appBar: AppBar(
        title: const Text('Detalle equipo'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => context.canPop()
              ? context.pop()
              : context.go('/equipos'),
        ),
      ),
      body: Center(child: Text('ID: $equipoId')),
    );
  }
}