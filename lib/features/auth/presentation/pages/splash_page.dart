// Página principal pública — primera impresión de AeeS Acústico.
// Usa CachedNetworkImage para equipos con fallback a íconos cuando no hay imagen.
// Las imágenes del hero y categorías vienen de Unsplash (CDN público).
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/whatsapp_service.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});
  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _fade;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1000));
    _fade = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
    _slide = Tween<Offset>(begin: const Offset(0, 0.06), end: Offset.zero)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      floatingActionButton: _WaFab(),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: FadeTransition(
              opacity: _fade,
              child: SlideTransition(
                  position: _slide, child: const _HeroSection()),
            ),
          ),
          const SliverToBoxAdapter(child: _StatsBar()),
          SliverToBoxAdapter(
            child: _SectionHeader('Nuestros equipos', '/equipos'),
          ),
          const SliverToBoxAdapter(child: _CategoriaStrip()),
          SliverToBoxAdapter(
            child: _SectionHeader('Disponibles ahora', '/equipos'),
          ),
          const SliverToBoxAdapter(child: _EquiposCarousel()),
          const SliverToBoxAdapter(child: _CombosCta()),
          const SliverToBoxAdapter(child: _GaleriaSection()),
          const SliverToBoxAdapter(child: _TrustBar()),
          const SliverToBoxAdapter(child: SizedBox(height: 90)),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  HERO — imagen de fondo de concierto + copy llamativo
// ─────────────────────────────────────────────────────────────────────────────
class _HeroSection extends StatelessWidget {
  const _HeroSection();

  @override
  Widget build(BuildContext context) {
    // Altura adaptativa: 360 en pantallas normales, más en pantallas altas.
    // No usar SafeArea aquí — el Scaffold.body ya posiciona el contenido
    // debajo del status bar. SafeArea dentro de SizedBox(height:400)
    // causaba overflow de ~46px al descontar insets dos veces.
    final screenH = MediaQuery.sizeOf(context).height;
    final heroH   = (screenH * 0.50).clamp(320.0, 420.0);

    return SizedBox(
      height: heroH,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Fondo — concierto profesional (Unsplash)
          CachedNetworkImage(
            imageUrl:
                'https://images.unsplash.com/photo-1540039155733-5bb30b53aa14?w=800&q=80&fit=crop',
            fit: BoxFit.cover,
            placeholder: (_, __) => Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF060D14), Color(0xFF0D1B2A)],
                ),
              ),
            ),
            errorWidget: (_, __, ___) => Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF060D14), Color(0xFF0D1B2A)],
                ),
              ),
            ),
          ),

          // Gradiente oscuro
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0x99000000),
                  Color(0xCC0D1B2A),
                  Color(0xFF0D1B2A),
                ],
                stops: [0.0, 0.6, 1.0],
              ),
            ),
          ),

          // Contenido — Padding simple, sin SafeArea (el Scaffold ya lo maneja)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Barra superior
                Row(children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(
                      'assets/logo/aeess.jpg',
                      height: 36,
                      errorBuilder: (_, __, ___) => Container(
                        width: 36, height: 36,
                        decoration: BoxDecoration(
                          color: AppTheme.primaryColor,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(Icons.speaker,
                            color: Colors.black, size: 20),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('AeeS Acústico',
                            style: TextStyle(
                                color: AppTheme.primaryColor,
                                fontWeight: FontWeight.w800,
                                fontSize: 15)),
                        Text('Rental AV Profesional',
                            style: Theme.of(context).textTheme.bodySmall),
                      ],
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () => context.go('/roles'),
                    style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 8)),
                    child: const Text('Ingresar',
                        style: TextStyle(fontSize: 13)),
                  ),
                ]),

                const Spacer(),

                // Badge disponible
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryColor.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                        color: AppTheme.primaryColor.withOpacity(0.4)),
                  ),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    Container(
                        width: 7, height: 7,
                        decoration: const BoxDecoration(
                            color: AppTheme.successColor,
                            shape: BoxShape.circle)),
                    const SizedBox(width: 6),
                    const Text('Equipos disponibles ahora',
                        style: TextStyle(
                            color: AppTheme.primaryColor,
                            fontSize: 11,
                            fontWeight: FontWeight.w600)),
                  ]),
                ),
                const SizedBox(height: 8),

                // Tagline — font 28 (no 38) para caber en pantallas < 700px
                const Text('Sonido e iluminación',
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                        height: 1.1,
                        fontSize: 28)),
                const Text('profesional para tu evento',
                    style: TextStyle(
                        color: AppTheme.primaryColor,
                        fontWeight: FontWeight.w900,
                        height: 1.1,
                        fontSize: 28)),
                const SizedBox(height: 12),

                // Botones CTA
                Row(children: [
                  ElevatedButton.icon(
                    onPressed: () => context.go('/combos'),
                    icon: const Icon(Icons.auto_awesome, size: 14),
                    label: const Text('Ver combos',
                        style: TextStyle(fontSize: 13)),
                    style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 10)),
                  ),
                  const SizedBox(width: 10),
                  OutlinedButton.icon(
                    onPressed: () => context.go('/equipos'),
                    icon: const Icon(Icons.inventory_2_outlined, size: 14),
                    label: const Text('Catálogo',
                        style: TextStyle(fontSize: 13)),
                    style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.white38),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 10)),
                  ),
                ]),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  BARRA DE ESTADÍSTICAS
// ─────────────────────────────────────────────────────────────────────────────
class _StatsBar extends StatelessWidget {
  const _StatsBar();

  static const _items = [
    ('35+', 'Equipos', Icons.inventory_2_outlined),
    ('5★', 'Calidad', Icons.star_outline),
    ('24h', 'Entrega', Icons.local_shipping_outlined),
    ('5+', 'Años', Icons.workspace_premium_outlined),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF111E2E), Color(0xFF0B1929)],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.borderColor, width: 0.5),
      ),
      child: Row(
        children: _items.asMap().entries.map((entry) {
          final (val, label, icon) = entry.value;
          final isLast = entry.key == _items.length - 1;
          return Expanded(
            child: Container(
              decoration: isLast
                  ? null
                  : const BoxDecoration(
                      border: Border(
                          right: BorderSide(
                              color: AppTheme.borderColor, width: 0.5))),
              child: Column(children: [
                Icon(icon, color: AppTheme.primaryColor, size: 20),
                const SizedBox(height: 4),
                Text(val,
                    style: const TextStyle(
                        color: AppTheme.primaryColor,
                        fontWeight: FontWeight.w800,
                        fontSize: 18)),
                Text(label,
                    style: const TextStyle(
                        color: AppTheme.textSecondary, fontSize: 10)),
              ]),
            ),
          );
        }).toList(),
      ),
    );
  }
}

Widget _SectionHeader(String title, String route) {
  return Builder(builder: (context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 28, 16, 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleMedium),
          TextButton(
            onPressed: () => context.go(route),
            child: const Text('Ver todo →'),
          ),
        ],
      ),
    );
  });
}

// ─────────────────────────────────────────────────────────────────────────────
//  CATEGORÍAS — tarjetas horizontales con imagen de fondo
// ─────────────────────────────────────────────────────────────────────────────
class _CategoriaStrip extends StatelessWidget {
  const _CategoriaStrip();

  static const _cats = [
    _Cat('Audio', Icons.speaker, Color(0xFF5B9CF5),
        'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=300&q=80',
        'Bafles · Mics · Consolas'),
    _Cat('Iluminación', Icons.light_mode, Color(0xFFF5A623),
        'https://images.unsplash.com/photo-1516450360452-9312f5e86fc7?w=300&q=80',
        'Moving heads · LED · Hazer'),
    _Cat('Video', Icons.tv, Color(0xFF5DCA82),
        'https://images.unsplash.com/photo-1492619375914-88005aa9e8fb?w=300&q=80',
        'Proyectores · LED wall'),
    _Cat('Estructura', Icons.foundation, Color(0xFFE8784A),
        'https://images.unsplash.com/photo-1528569937393-ee892b976f25?w=300&q=80',
        'Truss · Tarimas · Stands'),
    _Cat('Eléctrico', Icons.bolt, Color(0xFFAB7DF8),
        'https://images.unsplash.com/photo-1473341304170-971dccb5ac1e?w=300&q=80',
        'Generadores · Distros'),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 130,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemCount: _cats.length,
        itemBuilder: (_, i) {
          final c = _cats[i];
          return GestureDetector(
            onTap: () => context.go('/equipos'),
            child: SizedBox(
              width: 120,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Stack(fit: StackFit.expand, children: [
                  // Imagen de categoría con fallback
                  CachedNetworkImage(
                    imageUrl: c.img,
                    fit: BoxFit.cover,
                    placeholder: (_, __) => Container(
                      color: c.color.withOpacity(0.12),
                      child: Icon(c.icon, color: c.color, size: 36),
                    ),
                    errorWidget: (_, __, ___) => Container(
                      color: c.color.withOpacity(0.12),
                      child: Icon(c.icon, color: c.color, size: 36),
                    ),
                  ),
                  // Gradiente oscuro
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          c.color.withOpacity(0.3),
                          Colors.black87,
                        ],
                        stops: const [0.2, 0.6, 1.0],
                      ),
                    ),
                  ),
                  // Texto
                  Positioned(
                    left: 10, right: 10, bottom: 10,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(c.nombre,
                            style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontSize: 13)),
                        Text(c.sub,
                            style: const TextStyle(
                                color: Colors.white70, fontSize: 9),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis),
                      ],
                    ),
                  ),
                  // Ícono en esquina superior
                  Positioned(
                    top: 8, right: 8,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: c.color.withOpacity(0.8),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(c.icon, color: Colors.white, size: 14),
                    ),
                  ),
                ]),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _Cat {
  final String nombre, img, sub;
  final IconData icon;
  final Color color;
  const _Cat(this.nombre, this.icon, this.color, this.img, this.sub);
}

// ─────────────────────────────────────────────────────────────────────────────
//  CARRUSEL DE EQUIPOS — desde Firestore con imagen o ícono de fallback
// ─────────────────────────────────────────────────────────────────────────────
class _EquiposCarousel extends StatelessWidget {
  const _EquiposCarousel();

  static const _imgCat = {
    'Audio':
        'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=300&q=80',
    'Iluminación':
        'https://images.unsplash.com/photo-1516450360452-9312f5e86fc7?w=300&q=80',
    'Video':
        'https://images.unsplash.com/photo-1492619375914-88005aa9e8fb?w=300&q=80',
    'Estructura':
        'https://images.unsplash.com/photo-1528569937393-ee892b976f25?w=300&q=80',
    'Eléctrico':
        'https://images.unsplash.com/photo-1473341304170-971dccb5ac1e?w=300&q=80',
  };

  static const _colorCat = {
    'Audio': Color(0xFF5B9CF5),
    'Iluminación': Color(0xFFF5A623),
    'Video': Color(0xFF5DCA82),
    'Estructura': Color(0xFFE8784A),
    'Eléctrico': Color(0xFFAB7DF8),
  };

  static const _iconCat = {
    'Audio': Icons.speaker,
    'Iluminación': Icons.light_mode,
    'Video': Icons.tv,
    'Estructura': Icons.foundation,
    'Eléctrico': Icons.bolt,
  };

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('equipos')
            .where('cantidadDisponible', isGreaterThan: 0)
            .limit(12)
            .snapshots(),
        builder: (ctx, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          final docs = snap.data?.docs ?? [];
          if (docs.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.inventory_2_outlined,
                      size: 44, color: AppTheme.textSecondary),
                  const SizedBox(height: 8),
                  const Text('Carga el inventario demo desde admin',
                      style: TextStyle(color: AppTheme.textSecondary, fontSize: 12)),
                  const SizedBox(height: 10),
                  ElevatedButton.icon(
                    onPressed: () => context.go('/roles'),
                    icon: const Icon(Icons.login, size: 14),
                    label: const Text('Admin → Cargar inventario'),
                    style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 8),
                        textStyle: const TextStyle(fontSize: 12)),
                  ),
                ],
              ),
            );
          }

          return ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemCount: docs.length,
            itemBuilder: (_, i) {
              final d   = docs[i].data() as Map<String, dynamic>;
              final id  = docs[i].id;
              final cat = d['categoria'] as String? ?? '';
              final color = _colorCat[cat] ?? AppTheme.textSecondary;
              final icon  = _iconCat[cat]  ?? Icons.inventory_2_outlined;
              final imgUrl = d['fotoUrl'] as String? ?? _imgCat[cat];
              final precio = _dbl(d['precioPorDia']);
              final disp   = d['cantidadDisponible'] ?? 0;

              return GestureDetector(
                onTap: () => context.go('/equipos/$id'),
                child: Container(
                  width: 155,
                  decoration: BoxDecoration(
                    color: AppTheme.bgCard,
                    borderRadius: BorderRadius.circular(16),
                    border:
                        Border.all(color: AppTheme.borderColor, width: 0.5),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Imagen de equipo con fallback
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(16)),
                        child: SizedBox(
                          height: 95,
                          width: double.infinity,
                          child: imgUrl != null
                              ? CachedNetworkImage(
                                  imageUrl: imgUrl,
                                  fit: BoxFit.cover,
                                  placeholder: (_, __) => Container(
                                    color: color.withOpacity(0.1),
                                    child: Icon(icon,
                                        color: color, size: 36),
                                  ),
                                  errorWidget: (_, __, ___) => Container(
                                    color: color.withOpacity(0.1),
                                    child: Icon(icon,
                                        color: color, size: 36),
                                  ),
                                )
                              : Container(
                                  color: color.withOpacity(0.1),
                                  child: Icon(icon, color: color, size: 36),
                                ),
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.all(10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(d['nombre'] ?? '',
                                style: const TextStyle(
                                    color: AppTheme.textPrimary,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 12),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis),
                            const SizedBox(height: 6),
                            Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'S/. ${precio.toStringAsFixed(0)}/día',
                                  style: const TextStyle(
                                      color: AppTheme.primaryColor,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 13),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 5, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: AppTheme.successColor
                                        .withOpacity(0.15),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text('$disp disp.',
                                      style: const TextStyle(
                                          color: AppTheme.successColor,
                                          fontSize: 9,
                                          fontWeight: FontWeight.w600)),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  double _dbl(dynamic v) {
    if (v is int) return v.toDouble();
    if (v is double) return v;
    return double.tryParse('$v') ?? 0.0;
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  COMBOS CTA
// ─────────────────────────────────────────────────────────────────────────────
class _CombosCta extends StatelessWidget {
  const _CombosCta();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border:
            Border.all(color: AppTheme.primaryColor.withOpacity(0.3), width: 1),
      ),
      child: Stack(children: [
        // Imagen de fondo
        SizedBox(
          height: 170,
          width: double.infinity,
          child: CachedNetworkImage(
            imageUrl:
                'https://images.unsplash.com/photo-1492684223066-81342ee5ff30?w=600&q=80',
            fit: BoxFit.cover,
            placeholder: (_, __) =>
                Container(color: const Color(0xFF1A2D1A)),
            errorWidget: (_, __, ___) =>
                Container(color: const Color(0xFF1A2D1A)),
          ),
        ),
        // Overlay
        Container(
          height: 170,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                const Color(0xDD0D1B2A),
                const Color(0xAA0D1B2A),
              ],
            ),
          ),
        ),
        // Contenido
        SizedBox(
          height: 170,
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Row(children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppTheme.primaryColor.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text('✨ Combos inteligentes',
                          style: TextStyle(
                              color: AppTheme.primaryColor,
                              fontSize: 11,
                              fontWeight: FontWeight.w600)),
                    ),
                    const SizedBox(height: 8),
                    const Text('¿No sabes qué\nnecesitas?',
                        style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                            fontSize: 18,
                            height: 1.2)),
                    const SizedBox(height: 8),
                    ElevatedButton.icon(
                      onPressed: () => context.go('/combos'),
                      icon: const Icon(Icons.auto_awesome, size: 14),
                      label: const Text('Ver combos'),
                      style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 8),
                          textStyle: const TextStyle(fontSize: 13)),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Column(children: [
                _Chip('Boda', 'S/. 1,200'),
                const SizedBox(height: 6),
                _Chip('Corporativo', 'S/. 800'),
                const SizedBox(height: 6),
                _Chip('Fiesta', 'S/. 450'),
              ]),
            ]),
          ),
        ),
      ]),
    );
  }
}

class _Chip extends StatelessWidget {
  final String tipo, precio;
  const _Chip(this.tipo, this.precio);
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.black45,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppTheme.borderColor, width: 0.5),
      ),
      child: Column(children: [
        Text(tipo, style: const TextStyle(color: Colors.white60, fontSize: 9)),
        Text(precio,
            style: const TextStyle(
                color: AppTheme.primaryColor,
                fontSize: 12,
                fontWeight: FontWeight.w700)),
      ]),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  GALERÍA VISUAL — 3 imágenes en grilla para impacto visual
// ─────────────────────────────────────────────────────────────────────────────
class _GaleriaSection extends StatelessWidget {
  const _GaleriaSection();

  static const _imgs = [
    'https://images.unsplash.com/photo-1470225620780-dba8ba36b745?w=400&q=80',
    'https://images.unsplash.com/photo-1504680177321-2e6a879aac86?w=400&q=80',
    'https://images.unsplash.com/photo-1598550476439-6847785fcea6?w=400&q=80',
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Nuestro trabajo',
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          Row(children: [
            // Imagen grande izquierda
            Expanded(
              flex: 3,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: CachedNetworkImage(
                  imageUrl: _imgs[0],
                  height: 160,
                  fit: BoxFit.cover,
                  placeholder: (_, __) =>
                      Container(height: 160, color: AppTheme.bgCard),
                  errorWidget: (_, __, ___) => Container(
                      height: 160,
                      color: AppTheme.bgCard,
                      child: const Icon(Icons.music_note_outlined,
                          color: AppTheme.textSecondary, size: 40)),
                ),
              ),
            ),
            const SizedBox(width: 8),
            // Dos imágenes pequeñas a la derecha
            Expanded(
              flex: 2,
              child: Column(children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: CachedNetworkImage(
                    imageUrl: _imgs[1],
                    height: 76,
                    fit: BoxFit.cover,
                    placeholder: (_, __) =>
                        Container(height: 76, color: AppTheme.bgCard),
                    errorWidget: (_, __, ___) => Container(
                        height: 76,
                        color: AppTheme.bgCard,
                        child: const Icon(Icons.speaker,
                            color: AppTheme.textSecondary)),
                  ),
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: CachedNetworkImage(
                    imageUrl: _imgs[2],
                    height: 76,
                    fit: BoxFit.cover,
                    placeholder: (_, __) =>
                        Container(height: 76, color: AppTheme.bgCard),
                    errorWidget: (_, __, ___) => Container(
                        height: 76,
                        color: AppTheme.bgCard,
                        child: const Icon(Icons.foundation,
                            color: AppTheme.textSecondary)),
                  ),
                ),
              ]),
            ),
          ]),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  BARRA DE CONFIANZA + CTA FINAL
// ─────────────────────────────────────────────────────────────────────────────
class _TrustBar extends StatelessWidget {
  const _TrustBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 24, 16, 0),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppTheme.bgCard,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.borderColor, width: 0.5),
      ),
      child: Column(children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
          _Trust(Icons.verified_outlined, 'Certificados'),
          _Trust(Icons.support_agent_outlined, 'Soporte 24h'),
          _Trust(Icons.local_shipping_outlined, 'Delivery'),
          _Trust(Icons.lock_outlined, 'Garantía'),
        ]),
        const SizedBox(height: 16),
        const Divider(),
        const SizedBox(height: 14),
        Text('¿Listo para tu próximo evento?',
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(color: AppTheme.textPrimary),
            textAlign: TextAlign.center),
        const SizedBox(height: 4),
        const Text('Contáctanos y armamos el paquete perfecto para ti.',
            style: TextStyle(color: AppTheme.textSecondary, fontSize: 12),
            textAlign: TextAlign.center),
        const SizedBox(height: 14),
        Row(children: [
          Expanded(
            child: ElevatedButton.icon(
              onPressed: () => context.go('/roles'),
              icon: const Icon(Icons.rocket_launch_outlined, size: 15),
              label: const Text('Reservar'),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () => WhatsAppService.abrirChat(
                  mensaje:
                      '¡Hola! Quiero cotizar equipos audiovisuales para mi evento.'),
              icon: const Icon(Icons.chat_outlined, size: 15),
              label: const Text('WhatsApp'),
            ),
          ),
        ]),
      ]),
    );
  }
}

class _Trust extends StatelessWidget {
  final IconData icon;
  final String label;
  const _Trust(this.icon, this.label);
  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Icon(icon, color: AppTheme.primaryColor, size: 26),
      const SizedBox(height: 4),
      Text(label,
          style: const TextStyle(color: AppTheme.textSecondary, fontSize: 10),
          textAlign: TextAlign.center),
    ]);
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  FAB WHATSAPP
// ─────────────────────────────────────────────────────────────────────────────
class _WaFab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.extended(
      onPressed: () => WhatsAppService.abrirChat(
          mensaje:
              '¡Hola! Quiero información sobre equipos AV para mi evento.'),
      backgroundColor: const Color(0xFF25D366),
      icon: const Icon(Icons.chat, color: Colors.white),
      label: const Text('WhatsApp', style: TextStyle(color: Colors.white)),
    );
  }
}
