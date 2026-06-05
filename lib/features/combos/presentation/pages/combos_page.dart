// ============================================================================
//  lib/features/combos/presentation/pages/combos_page.dart
//  Lógica real de combos por personas/evento — sin necesitar Gemini aún
// ============================================================================
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';

// Modelo de combo
class _Combo {
  final String       id, nombre, tagline, nivel;
  final double       precioPorDia;
  final List<String> incluye;
  final bool         incluyeTecnico, incluyeGenerador;
  final int          personasMin, personasMax;
  final List<String> eventos;

  const _Combo({
    required this.id,
    required this.nombre,
    required this.tagline,
    required this.nivel,
    required this.precioPorDia,
    required this.incluye,
    required this.personasMin,
    required this.personasMax,
    required this.eventos,
    this.incluyeTecnico   = false,
    this.incluyeGenerador = false,
  });
}

// Base de combos predefinidos
const _combos = [
  _Combo(
    id: 'combo_basico_50',
    nombre: 'Combo Básico',
    tagline: 'Lo esencial para reuniones pequeñas',
    nivel: 'Esencial',
    precioPorDia: 180,
    personasMin: 1,
    personasMax: 50,
    eventos: ['corporativo', 'conferencia', 'otro'],
    incluye: [
      'Columnas de sonido x2 — para que se escuche bien',
      'Micrófono inalámbrico x1 — para el presentador',
      'Cables y conexiones incluidos',
    ],
  ),
  _Combo(
    id: 'combo_matrimonio',
    nombre: 'Combo Matrimonio',
    tagline: 'Elegante y completo para tu día especial',
    nivel: 'Fiesta',
    precioPorDia: 550,
    personasMin: 50,
    personasMax: 200,
    eventos: ['matrimonio', 'otro'],
    incluyeTecnico: true,
    incluye: [
      'Sistema de sonido — para toda la sala',
      'Micrófonos inalámbricos x3 — votos, presentador y DJ',
      'Luces de ambiente x8 — colores para el escenario',
      'Técnico de sonido incluido',
    ],
  ),
  _Combo(
    id: 'combo_corporativo',
    nombre: 'Combo Corporativo',
    tagline: 'Profesional para eventos de empresa',
    nivel: 'Fiesta',
    precioPorDia: 420,
    personasMin: 50,
    personasMax: 200,
    eventos: ['corporativo', 'conferencia', 'graduacion'],
    incluye: [
      'Sistema de sonido — cobertura total del auditorio',
      'Proyector 5000lm — presentaciones nítidas',
      'Pantalla de proyección — visible desde todos los ángulos',
      'Micrófonos x4 — presentador, panel y preguntas',
      'Técnico de soporte incluido',
    ],
    incluyeTecnico: true,
  ),
  _Combo(
    id: 'combo_fiesta_grande',
    nombre: 'Combo Fiesta Grande',
    tagline: 'El más pedido para conciertos y shows',
    nivel: 'Producción',
    precioPorDia: 920,
    personasMin: 150,
    personasMax: 350,
    eventos: ['concierto', 'matrimonio', 'graduacion', 'otro'],
    incluyeTecnico: true,
    incluyeGenerador: true,
    incluye: [
      'Line Array 500W x4 — se escucha en todo el espacio exterior',
      'Subwoofers x2 — graves potentes para música',
      'Mezcladora 16 canales — control total del sonido',
      'Micrófonos inalámbricos x3 — vocalistas y presentador',
      'Luces PAR LED x12 — show de colores en el escenario',
      'Generador 10KVA — sin necesitar electricidad del local',
      'Técnico de sonido y luces durante todo el evento',
    ],
  ),
  _Combo(
    id: 'combo_produccion',
    nombre: 'Combo Producción',
    tagline: 'Experiencia profesional de alto nivel',
    nivel: 'Premium',
    precioPorDia: 1800,
    personasMin: 300,
    personasMax: 9999,
    eventos: ['concierto', 'otro'],
    incluyeTecnico: true,
    incluyeGenerador: true,
    incluye: [
      'Sistema Line Array profesional x8 — potencia para multitudes',
      'Subwoofers profesionales x4',
      'Mezcladora digital 32 canales',
      'Cabezas móviles x6 — show de luces profesional',
      'Laser y efectos especiales',
      'Pantalla LED gigante — visible desde todo el recinto',
      'Generador industrial 20KVA',
      '2 técnicos especializados — sonido y luces',
    ],
  ),
];

class CombosPage extends StatefulWidget {
  const CombosPage({super.key});

  @override
  State<CombosPage> createState() => _CombosPageState();
}

class _CombosPageState extends State<CombosPage> {
  // Paso 1: personas
  String _rangoPersonas = '';
  // Paso 2: tipo de evento
  String _tipoEvento = '';
  // Paso 3: espacio
  String _espacio    = '';

  bool _mostrarResultados = false;

  final _rangos = [
    ('Hasta 50',  'Reunión pequeña',   1,   50),
    ('50 – 150',  'Evento mediano',   51,  150),
    ('150 – 300', 'Evento grande',   151,  300),
    ('300+',      'Producción mayor', 301, 9999),
  ];

  final _eventos = [
    ('concierto',    'Concierto / Show', Icons.music_note),
    ('matrimonio',   'Matrimonio',       Icons.favorite),
    ('corporativo',  'Corporativo',      Icons.business),
    ('graduacion',   'Graduación',       Icons.school),
    ('conferencia',  'Conferencia',      Icons.mic),
    ('otro',         'Otro evento',      Icons.event),
  ];

  int get _personasMin {
    final r = _rangos.firstWhere((r) => r.$1 == _rangoPersonas,
        orElse: () => ('', '', 0, 0));
    return r.$3;
  }

  int get _personasMax {
    final r = _rangos.firstWhere((r) => r.$1 == _rangoPersonas,
        orElse: () => ('', '', 0, 0));
    return r.$4;
  }

  List<_Combo> get _combosRecomendados {
    if (_rangoPersonas.isEmpty || _tipoEvento.isEmpty) {
      return [];
    }
    return _combos.where((c) {
      final personasOk = c.personasMin <= _personasMin &&
          c.personasMax >= _personasMin;
      final eventoOk = c.eventos.contains(_tipoEvento);
      return personasOk || eventoOk;
    }).toList()
      ..sort((a, b) => a.precioPorDia.compareTo(b.precioPorDia));
  }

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
      body: _mostrarResultados
          ? _buildResultados(context)
          : _buildFormulario(context),
    );
  }

  Widget _buildFormulario(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // Banner
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  const Icon(Icons.auto_awesome,
                      color: AppTheme.primaryColor, size: 28),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        Text('Sin tecnicismos, sin marcas',
                            style: Theme.of(context)
                                .textTheme.titleMedium),
                        Text(
                            'Dinos qué necesitas y armamos tu kit',
                            style: Theme.of(context)
                                .textTheme.bodySmall),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Paso 1 — Personas
          const _StepLabel(numero: '1', texto: '¿Cuántas personas?'),
          const SizedBox(height: 10),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics:
                const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            childAspectRatio: 2.5,
            children: _rangos.map((r) {
              final sel = _rangoPersonas == r.$1;
              return _OpcionChip(
                titulo: r.$1,
                subtitulo: r.$2,
                seleccionado: sel,
                onTap: () =>
                    setState(() => _rangoPersonas = r.$1),
              );
            }).toList(),
          ),

          const SizedBox(height: 20),

          // Paso 2 — Tipo de evento
          const _StepLabel(numero: '2', texto: '¿Tipo de evento?'),
          const SizedBox(height: 10),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics:
                const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            childAspectRatio: 3,
            children: _eventos.map((e) {
              final sel = _tipoEvento == e.$1;
              return _OpcionChipIcono(
                icono: e.$3,
                label: e.$2,
                seleccionado: sel,
                onTap: () =>
                    setState(() => _tipoEvento = e.$1),
              );
            }).toList(),
          ),

          const SizedBox(height: 20),

          // Paso 3 — Espacio
          const _StepLabel(numero: '3', texto: '¿Dónde será?'),
          const SizedBox(height: 10),
          Row(children: [
            Expanded(child: _OpcionChipIcono(
              icono: Icons.home,
              label: 'Interior / Salón',
              seleccionado: _espacio == 'interior',
              onTap: () =>
                  setState(() => _espacio = 'interior'),
            )),
            const SizedBox(width: 8),
            Expanded(child: _OpcionChipIcono(
              icono: Icons.park,
              label: 'Exterior',
              seleccionado: _espacio == 'exterior',
              onTap: () =>
                  setState(() => _espacio = 'exterior'),
            )),
          ]),

          const SizedBox(height: 24),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed:
                  _rangoPersonas.isNotEmpty &&
                          _tipoEvento.isNotEmpty
                      ? () => setState(
                          () => _mostrarResultados = true)
                      : null,
              icon: const Icon(Icons.auto_awesome),
              label: const Text('Ver combos para mi evento'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResultados(BuildContext context) {
    final combos = _combosRecomendados;
    return Column(
      children: [

        // Header con el resumen
        Container(
          padding: const EdgeInsets.all(14),
          color: AppTheme.bgCard,
          child: Row(
            children: [
              Expanded(
                child: Wrap(
                  spacing: 6,
                  children: [
                    _PillTag(label: _rangoPersonas),
                    _PillTag(label: _tipoEvento),
                    if (_espacio.isNotEmpty)
                      _PillTag(label: _espacio),
                  ],
                ),
              ),
              TextButton(
                onPressed: () => setState(
                    () => _mostrarResultados = false),
                child: const Text('Cambiar'),
              ),
            ],
          ),
        ),

        // Lista de combos
        Expanded(
          child: combos.isEmpty
              ? const Center(
                  child: Text(
                      'No encontramos combos para ese evento.\nContáctanos para un presupuesto personalizado.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: AppTheme.textSecondary)),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: combos.length,
                  itemBuilder: (ctx, i) =>
                      _ComboCard(combo: combos[i],
                          esRecomendado: i == 0),
                ),
        ),
      ],
    );
  }
}

// ── Widgets auxiliares ───────────────────────────────────────────────────────

class _StepLabel extends StatelessWidget {
  final String numero, texto;
  const _StepLabel({required this.numero,
      required this.texto});

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      CircleAvatar(
        radius: 12,
        backgroundColor: AppTheme.primaryColor,
        child: Text(numero,
            style: const TextStyle(
                color: AppTheme.bgDark,
                fontSize: 12,
                fontWeight: FontWeight.w600)),
      ),
      const SizedBox(width: 8),
      Text(texto,
          style: Theme.of(context).textTheme.titleMedium),
    ]);
  }
}

class _OpcionChip extends StatelessWidget {
  final String titulo, subtitulo;
  final bool   seleccionado;
  final VoidCallback onTap;
  const _OpcionChip({required this.titulo,
      required this.subtitulo, required this.seleccionado,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: seleccionado
              ? AppTheme.primaryColor.withOpacity(0.15)
              : AppTheme.bgCard,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: seleccionado
                ? AppTheme.primaryColor
                : AppTheme.borderColor,
            width: seleccionado ? 1.5 : 0.5,
          ),
        ),
        padding: const EdgeInsets.all(10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(titulo,
                style: TextStyle(
                    color: seleccionado
                        ? AppTheme.primaryColor
                        : AppTheme.textPrimary,
                    fontWeight: FontWeight.w600,
                    fontSize: 13)),
            Text(subtitulo,
                style: const TextStyle(
                    color: AppTheme.textSecondary,
                    fontSize: 10)),
          ],
        ),
      ),
    );
  }
}

class _OpcionChipIcono extends StatelessWidget {
  final IconData icono;
  final String   label;
  final bool     seleccionado;
  final VoidCallback onTap;
  const _OpcionChipIcono({required this.icono,
      required this.label, required this.seleccionado,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: seleccionado
              ? AppTheme.primaryColor.withOpacity(0.15)
              : AppTheme.bgCard,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: seleccionado
                ? AppTheme.primaryColor
                : AppTheme.borderColor,
            width: seleccionado ? 1.5 : 0.5,
          ),
        ),
        padding: const EdgeInsets.symmetric(
            horizontal: 10, vertical: 8),
        child: Row(children: [
          Icon(icono,
              color: seleccionado
                  ? AppTheme.primaryColor
                  : AppTheme.textSecondary,
              size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Text(label,
                style: TextStyle(
                    color: seleccionado
                        ? AppTheme.primaryColor
                        : AppTheme.textPrimary,
                    fontSize: 12),
                overflow: TextOverflow.ellipsis),
          ),
        ]),
      ),
    );
  }
}

class _PillTag extends StatelessWidget {
  final String label;
  const _PillTag({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
          horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        color: AppTheme.primaryColor.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
            color: AppTheme.primaryColor.withOpacity(0.4)),
      ),
      child: Text(label,
          style: const TextStyle(
              color: AppTheme.primaryColor,
              fontSize: 11)),
    );
  }
}

class _ComboCard extends StatelessWidget {
  final _Combo combo;
  final bool   esRecomendado;
  const _ComboCard({required this.combo,
      required this.esRecomendado});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      shape: esRecomendado
          ? RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: const BorderSide(
                  color: AppTheme.primaryColor, width: 1.5))
          : null,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    if (esRecomendado)
                      Container(
                        margin: const EdgeInsets.only(
                            bottom: 6),
                        padding:
                            const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppTheme.primaryColor
                              .withOpacity(0.2),
                          borderRadius:
                              BorderRadius.circular(20),
                        ),
                        child: const Text(
                            'Recomendado para ti',
                            style: TextStyle(
                                color: AppTheme.primaryColor,
                                fontSize: 10,
                                fontWeight:
                                    FontWeight.w600)),
                      ),
                    Text(combo.nombre,
                        style: Theme.of(context)
                            .textTheme.titleLarge),
                    Text(combo.tagline,
                        style: Theme.of(context)
                            .textTheme.bodySmall),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'S/.${combo.precioPorDia.toStringAsFixed(0)}',
                    style: const TextStyle(
                        color: AppTheme.primaryColor,
                        fontSize: 20,
                        fontWeight: FontWeight.w600),
                  ),
                  const Text('/día',
                      style: TextStyle(
                          color: AppTheme.textSecondary,
                          fontSize: 11)),
                ],
              ),
            ]),
            const SizedBox(height: 12),
            ...combo.incluye.map((item) => Padding(
                  padding:
                      const EdgeInsets.only(bottom: 5),
                  child: Row(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.check_circle,
                          color: AppTheme.successColor,
                          size: 16),
                      const SizedBox(width: 8),
                      Expanded(
                          child: Text(item,
                              style: Theme.of(context)
                                  .textTheme.bodySmall)),
                    ],
                  ),
                )),
            if (combo.incluyeTecnico ||
                combo.incluyeGenerador) ...[
              const SizedBox(height: 6),
              Wrap(spacing: 6, children: [
                if (combo.incluyeTecnico)
                  const _TagBadge(
                      label: '✓ Técnico incluido',
                      color: AppTheme.successColor),
                if (combo.incluyeGenerador)
                  const _TagBadge(
                      label: '✓ Generador incluido',
                      color: Color(0xFF5B9CF5)),
              ]),
            ],
            const SizedBox(height: 14),
            Row(children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () =>
                      context.go('/combos/${combo.id}'),
                  child: const Text('Ver detalle'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton(
                  onPressed: () => context.go(
                      '/reservas/nueva?comboId=${combo.id}'),
                  child: const Text('Reservar'),
                ),
              ),
            ]),
          ],
        ),
      ),
    );
  }
}

class _TagBadge extends StatelessWidget {
  final String label;
  final Color  color;
  const _TagBadge({required this.label,
      required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
          horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
            color: color.withOpacity(0.4), width: 0.5),
      ),
      child: Text(label,
          style: TextStyle(
              color: color,
              fontSize: 10,
              fontWeight: FontWeight.w500)),
    );
  }
}