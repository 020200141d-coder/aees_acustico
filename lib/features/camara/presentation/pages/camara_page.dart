// ============================================================================
//  lib/features/camara/presentation/pages/camara_page.dart
// ============================================================================
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';

class CamaraPage extends StatelessWidget {
  final String? equipoId;
  final String  tipoFoto;
  const CamaraPage({super.key, this.equipoId,
      this.tipoFoto = 'catalogo'});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      appBar: AppBar(
        title: const Text('Foto del equipo'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => context.canPop()
              ? context.pop()
              : context.go('/home'),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              height: 260,
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppTheme.bgCard,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                    color: AppTheme.borderColor, width: 0.5),
              ),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.camera_alt_outlined,
                      size: 64, color: AppTheme.textSecondary),
                  SizedBox(height: 12),
                  Text('Toca para tomar foto',
                      style: TextStyle(
                          color: AppTheme.textSecondary)),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text('Tipo de foto: $tipoFoto',
                style: Theme.of(context).textTheme.bodyMedium),
            if (equipoId != null)
              Text('Equipo: $equipoId',
                  style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: 24),
            Row(children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.camera_alt),
                  label: const Text('Tomar foto'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.photo_library),
                  label: const Text('Galería'),
                ),
              ),
            ]),
          ],
        ),
      ),
    );
  }
}