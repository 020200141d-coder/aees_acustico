import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';

class ComboDetailPage extends StatelessWidget {
  final String comboId;
  const ComboDetailPage({super.key, required this.comboId});

  static const _combosData = {
    'combo_basico_50': {
      'nombre': 'Combo Básico',
      'tagline': 'Lo esencial para reuniones pequeñas',
      'precio': 180.0,
      'personas': 'Hasta 50 personas',
      'incluye': [
        ('Columnas de sonido x2', 'Para que se escuche bien en toda la sala', Icons.speaker),
        ('Micrófono inalámbrico x1', 'Para el presentador o expositor', Icons.mic),
        ('Cables y conexiones', 'Todo incluido, sin costos extras', Icons.cable),
      ],
      'tecnico': false,
      'generador': false,
    },
    'combo_matrimonio': {
      'nombre': 'Combo Matrimonio',
      'tagline': 'Elegante y completo para tu día especial',
      'precio': 550.0,
      'personas': '50 a 200 personas',
      'incluye': [
        ('Sistema de sonido', 'Cobertura total del salón', Icons.speaker),
        ('Micrófonos inalámbricos x3', 'Para votos, presentador y DJ', Icons.mic),
        ('Luces de ambiente x8', 'Colores para crear el ambiente perfecto', Icons.light_mode),
        ('Técnico de sonido', 'Presente durante todo el evento', Icons.person),
      ],
      'tecnico': true,
      'generador': false,
    },
    'combo_corporativo': {
      'nombre': 'Combo Corporativo',
      'tagline': 'Profesional para eventos de empresa',
      'precio': 420.0,
      'personas': '50 a 200 personas',
      'incluye': [
        ('Sistema de sonido', 'Cobertura total del auditorio', Icons.speaker),
        ('Proyector 5000lm', 'Presentaciones nítidas y claras', Icons.tv),
        ('Pantalla de proyección', 'Visible desde todos los ángulos', Icons.screenshot_monitor),
        ('Micrófonos x4', 'Para presentador, panel y preguntas', Icons.mic),
        ('Técnico de soporte', 'Soporte técnico incluido', Icons.person),
      ],
      'tecnico': true,
      'generador': false,
    },
    'combo_fiesta_grande': {
      'nombre': 'Combo Fiesta Grande',
      'tagline': 'El más pedido para conciertos y shows',
      'precio': 920.0,
      'personas': '150 a 350 personas',
      'incluye': [
        ('Line Array 500W x4', 'Se escucha en todo el espacio exterior', Icons.speaker),
        ('Subwoofers x2', 'Graves potentes para música en vivo', Icons.graphic_eq),
        ('Mezcladora 16 canales', 'Control total del sonido', Icons.tune),
        ('Micrófonos inalámbricos x3', 'Para vocalistas y presentador', Icons.mic),
        ('Luces PAR LED x12', 'Show de colores en el escenario', Icons.light_mode),
        ('Generador 10KVA', 'Sin necesitar electricidad del local', Icons.bolt),
        ('Técnico de sonido y luces', 'Durante todo el evento', Icons.person),
      ],
      'tecnico': true,
      'generador': true,
    },
    'combo_produccion': {
      'nombre': 'Combo Producción',
      'tagline': 'Experiencia profesional de alto nivel',
      'precio': 1800.0,
      'personas': '300+ personas',
      'incluye': [
        ('Line Array profesional x8', 'Potencia para multitudes', Icons.speaker),
        ('Subwoofers profesionales x4', 'Graves de alta potencia', Icons.graphic_eq),
        ('Mezcladora digital 32ch', 'Control digital profesional', Icons.tune),
        ('Cabezas móviles x6', 'Show de luces profesional', Icons.light_mode),
        ('Pantalla LED gigante', 'Visible desde todo el recinto', Icons.tv),
        ('Generador industrial 20KVA', 'Potencia para toda la producción', Icons.bolt),
        ('2 técnicos especializados', 'Sonido y luces por separado', Icons.people),
      ],
      'tecnico': true,
      'generador': true,
    },
  };

  @override
  Widget build(BuildContext context) {
    final data = _combosData[comboId] ?? _combosData['combo_fiesta_grande']!;
    final nombre    = data['nombre']    as String;
    final tagline   = data['tagline']   as String;
    final precio    = data['precio']    as double;
    final personas  = data['personas']  as String;
    final incluye   = data['incluye']   as List;
    final tecnico   = data['tecnico']   as bool;
    final generador = data['generador'] as bool;

    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      appBar: AppBar(
        title: Text(nombre),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => context.canPop()
              ? context.pop()
              : context.go('/combos'),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              color: AppTheme.bgCard,
              child: Column(
                children: [
                  Container(
                    width: 64, height: 64,
                    decoration: BoxDecoration(
                      color: AppTheme.primaryColor.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(Icons.star,
                        color: AppTheme.primaryColor, size: 32),
                  ),
                  const SizedBox(height: 12),
                  Text(nombre,
                      style: Theme.of(context).textTheme.headlineMedium,
                      textAlign: TextAlign.center),
                  Text(tagline,
                      style: Theme.of(context).textTheme.bodyMedium,
                      textAlign: TextAlign.center),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text('S/.${precio.toStringAsFixed(0)}',
                          style: const TextStyle(
                              color: AppTheme.primaryColor,
                              fontSize: 28,
                              fontWeight: FontWeight.w600)),
                      const Text('/día',
                          style: TextStyle(
                              color: AppTheme.textSecondary,
                              fontSize: 14)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(personas,
                        style: const TextStyle(
                            color: AppTheme.primaryColor,
                            fontSize: 12)),
                  ),
                ],
              ),
            ),

            // Stats
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(children: [
                _StatBadge(
                  icono: Icons.inventory_2_outlined,
                  label: '${incluye.length} equipos',
                  color: AppTheme.primaryColor),
                const SizedBox(width: 8),
                if (tecnico)
                  const _StatBadge(
                    icono: Icons.person,
                    label: 'Técnico incluido',
                    color: AppTheme.successColor),
                const SizedBox(width: 8),
                if (generador)
                  const _StatBadge(
                    icono: Icons.bolt,
                    label: 'Generador incluido',
                    color: Color(0xFF5B9CF5)),
              ]),
            ),

            // Qué incluye
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('¿Qué incluye exactamente?',
                      style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 10),
                  ...incluye.map((item) {
                    final tupla = item as (String, String, IconData);
                    return Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: ListTile(
                        leading: Icon(tupla.$3,
                            color: AppTheme.primaryColor),
                        title: Text(tupla.$1,
                            style: Theme.of(context)
                                .textTheme.titleMedium),
                        subtitle: Text(tupla.$2,
                            style: Theme.of(context)
                                .textTheme.bodySmall),
                      ),
                    );
                  }),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Botones
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(children: [
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () => context.go(
                        '/reservas/nueva?comboId=$comboId'),
                    icon: const Icon(Icons.calendar_today),
                    label: const Text('Reservar este combo'),
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () => context.go('/combos'),
                    child: const Text('Ver otros combos'),
                  ),
                ),
                const SizedBox(height: 20),
              ]),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatBadge extends StatelessWidget {
  final IconData icono;
  final String label;
  final Color color;
  const _StatBadge({required this.icono,
      required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(
            vertical: 8, horizontal: 8),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
              color: color.withOpacity(0.3), width: 0.5),
        ),
        child: Row(children: [
          Icon(icono, color: color, size: 16),
          const SizedBox(width: 6),
          Expanded(
            child: Text(label,
                style: TextStyle(
                    color: color, fontSize: 11,
                    fontWeight: FontWeight.w500),
                overflow: TextOverflow.ellipsis),
          ),
        ]),
      ),
    );
  }
}