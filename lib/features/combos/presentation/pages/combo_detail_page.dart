// ============================================================================
//  lib/features/combos/presentation/pages/combo_detail_page.dart
// ============================================================================
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';

class ComboDetailPage extends StatelessWidget {
  final String comboId;
  const ComboDetailPage({super.key, required this.comboId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      appBar: AppBar(
        title: const Text('Combo Fiesta Grande'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => context.canPop()
              ? context.pop()
              : context.go('/combos'),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    Container(
                      width: 48, height: 48,
                      decoration: BoxDecoration(
                        color: AppTheme.primaryColor.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.star,
                          color: AppTheme.primaryColor),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Combo Fiesta Grande',
                              style: Theme.of(context)
                                  .textTheme.titleLarge),
                          Text('Para 150–300 personas · Exterior',
                              style: Theme.of(context)
                                  .textTheme.bodySmall),
                        ],
                      ),
                    ),
                  ]),
                  const SizedBox(height: 12),
                  Text('S/.920/día',
                      style: Theme.of(context)
                          .textTheme.headlineMedium
                          ?.copyWith(color: AppTheme.primaryColor)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text('¿Qué incluye?',
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          ...[
            ('Sistema de sonido principal',
                'Para que se escuche en todo el espacio',
                Icons.speaker),
            ('Mesa de control',
                'Para balancear sonido e instrumentos',
                Icons.tune),
            ('Micrófonos inalámbricos x3',
                'Para vocalistas y presentador',
                Icons.mic),
            ('Luces PAR LED x12',
                'Para iluminar el escenario de noche',
                Icons.light_mode),
            ('Generador 10 KVA',
                'No necesitas electricidad del local',
                Icons.bolt),
            ('Técnico de sonido',
                'Alguien de AeeS durante todo el evento',
                Icons.person),
          ].map((item) => Card(
            margin: const EdgeInsets.only(bottom: 8),
            child: ListTile(
              leading: Icon(item.$3, color: AppTheme.primaryColor),
              title: Text(item.$1,
                  style: Theme.of(context).textTheme.titleMedium),
              subtitle: Text(item.$2,
                  style: Theme.of(context).textTheme.bodySmall),
            ),
          )),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () =>
                context.go('/reservas/nueva?comboId=$comboId'),
            icon: const Icon(Icons.calendar_today),
            label: const Text('Reservar este combo'),
          ),
          const SizedBox(height: 8),
          OutlinedButton(
            onPressed: () => context.go('/combos'),
            child: const Text('Ver otros combos'),
          ),
        ],
      ),
    );
  }
}