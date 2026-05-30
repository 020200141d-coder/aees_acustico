// ============================================================================
//  lib/features/combos/presentation/pages/combos_page.dart
// ============================================================================
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';

class CombosPage extends StatelessWidget {
  const CombosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      appBar: AppBar(
        title: const Text('Encuentra tu combo'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => context.canPop()
              ? context.pop()
              : context.go('/'),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Sin tecnicismos, sin marcas',
                        style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 4),
                    Text(
                        'Solo dinos qué necesitas y armamos el kit perfecto',
                        style: Theme.of(context).textTheme.bodyMedium),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text('¿Cuántas personas asistirán?',
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 10),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              childAspectRatio: 2,
              children: const [
                _PersonasChip(rango: 'Hasta 50',  desc: 'Reunión pequeña'),
                _PersonasChip(rango: '50 – 150',  desc: 'Evento mediano'),
                _PersonasChip(rango: '150 – 300', desc: 'Evento grande',
                    selected: true),
                _PersonasChip(rango: '300+',       desc: 'Producción mayor'),
              ],
            ),
            const SizedBox(height: 16),
            Text('¿Tipo de evento?',
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: const [
                _EventoChip(label: 'Concierto',   selected: true),
                _EventoChip(label: 'Matrimonio'),
                _EventoChip(label: 'Corporativo'),
                _EventoChip(label: 'Graduación'),
                _EventoChip(label: 'Conferencia'),
                _EventoChip(label: 'Otro'),
              ],
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => context.go('/combos/1'),
                icon: const Icon(Icons.auto_awesome),
                label: const Text('Ver combos para mi evento'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PersonasChip extends StatelessWidget {
  final String rango, desc;
  final bool   selected;
  const _PersonasChip({required this.rango, required this.desc,
      this.selected = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: selected
            ? AppTheme.primaryColor.withOpacity(0.15)
            : AppTheme.bgCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: selected ? AppTheme.primaryColor : AppTheme.borderColor,
          width: selected ? 1.5 : 0.5,
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(rango,
              style: TextStyle(
                  color: selected
                      ? AppTheme.primaryColor
                      : AppTheme.textPrimary,
                  fontWeight: FontWeight.w600,
                  fontSize: 13)),
          Text(desc,
              style: const TextStyle(
                  color: AppTheme.textSecondary, fontSize: 10)),
        ],
      ),
    );
  }
}

class _EventoChip extends StatelessWidget {
  final String label;
  final bool   selected;
  const _EventoChip({required this.label, this.selected = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: selected
            ? AppTheme.primaryColor.withOpacity(0.15)
            : AppTheme.bgCard,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: selected ? AppTheme.primaryColor : AppTheme.borderColor,
          width: 0.5,
        ),
      ),
      child: Text(label,
          style: TextStyle(
              color: selected
                  ? AppTheme.primaryColor
                  : AppTheme.textSecondary,
              fontSize: 12)),
    );
  }
}