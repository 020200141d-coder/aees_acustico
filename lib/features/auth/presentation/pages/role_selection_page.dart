import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/whatsapp_service.dart';

class RoleSelectionPage extends StatefulWidget {
  const RoleSelectionPage({super.key});

  @override
  State<RoleSelectionPage> createState() => _RoleSelectionPageState();
}

class _RoleSelectionPageState extends State<RoleSelectionPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _fade;
  late Animation<Offset> _slideUp;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 700));
    _fade = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
    _slideUp = Tween<Offset>(
      begin: const Offset(0, 0.12),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: Stack(
        children: [
          // ── FONDO GRADIENTE ──────────────────────────────
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF030810),
                  Color(0xFF0D1B2A),
                  Color(0xFF0A1520),
                ],
              ),
            ),
          ),

          // ── ELEMENTOS DECORATIVOS (equipos) ──────────────
          Positioned(
            top: size.height * 0.05,
            left: -40,
            child: Icon(Icons.speaker,
                size: 220,
                color: AppTheme.primaryColor.withOpacity(0.035)),
          ),
          Positioned(
            top: size.height * 0.25,
            right: -50,
            child: Icon(Icons.light_mode,
                size: 180,
                color: AppTheme.secondaryColor.withOpacity(0.04)),
          ),
          Positioned(
            bottom: size.height * 0.18,
            left: size.width * 0.3,
            child: Icon(Icons.tv,
                size: 150,
                color: AppTheme.primaryColor.withOpacity(0.03)),
          ),
          Positioned(
            bottom: 60,
            right: -20,
            child: Icon(Icons.bolt,
                size: 140,
                color: const Color(0xFFAB7DF8).withOpacity(0.04)),
          ),

          // ── CONTENIDO PRINCIPAL ───────────────────────────
          SafeArea(
            child: FadeTransition(
              opacity: _fade,
              child: SlideTransition(
                position: _slideUp,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    children: [
                      const SizedBox(height: 24),

                      // Logo
                      Image.asset('assets/logo/aeess.jpg',
                          height: 72),
                      const SizedBox(height: 10),
                      Text('AeeS Acústico',
                          style: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(
                                  color: AppTheme.primaryColor,
                                  fontWeight: FontWeight.w800)),
                      Text('Soluciones Audiovisuales Profesionales',
                          style: Theme.of(context).textTheme.bodyMedium),
                      const SizedBox(height: 20),

                      // Equipos visuales mini
                      _EquipmentShowcase(),
                      const SizedBox(height: 20),

                      // Pregunta
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 8),
                        decoration: BoxDecoration(
                          color: AppTheme.primaryColor.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(
                              color: AppTheme.primaryColor.withOpacity(0.2)),
                        ),
                        child: Text('¿Cómo deseas ingresar?',
                            style: TextStyle(
                                color: AppTheme.primaryColor,
                                fontWeight: FontWeight.w500,
                                fontSize: 14)),
                      ),
                      const SizedBox(height: 20),

                      // Grid de roles
                      Expanded(
                        child: GridView.count(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          physics: const NeverScrollableScrollPhysics(),
                          children: [
                            _RoleCard(
                              icon: Icons.visibility_outlined,
                              title: 'Explorar',
                              subtitle: 'Ver equipos y precios\nsin registrarte',
                              color: AppTheme.textSecondary,
                              badge: 'GRATIS',
                              onTap: () => context.go('/'),
                            ),
                            _RoleCard(
                              icon: Icons.person_outline,
                              title: 'Cliente',
                              subtitle: 'Reserva equipos\npara tu evento',
                              color: const Color(0xFF5B9CF5),
                              badge: 'POPULAR',
                              onTap: () => context.go('/login?rol=cliente'),
                            ),
                            _RoleCard(
                              icon: Icons.build_circle_outlined,
                              title: 'Operaciones',
                              subtitle: 'Inventario, QR\ny logística',
                              color: AppTheme.secondaryColor,
                              badge: 'STAFF',
                              onTap: () =>
                                  context.go('/login?rol=jefe_operaciones'),
                            ),
                            _RoleCard(
                              icon: Icons.shield_outlined,
                              title: 'Admin',
                              subtitle: 'Control total\ndel negocio',
                              color: AppTheme.primaryColor,
                              badge: 'PRO',
                              onTap: () => context.go('/login?rol=admin'),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 12),
                      // WhatsApp bottom
                      GestureDetector(
                        onTap: () => WhatsAppService.abrirChat(
                            mensaje:
                                '¡Hola! Necesito información sobre renta de equipos audiovisuales.'),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 10),
                          decoration: BoxDecoration(
                            color: const Color(0xFF25D366).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(
                                color: const Color(0xFF25D366).withOpacity(0.4)),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.chat,
                                  color: const Color(0xFF25D366), size: 18),
                              const SizedBox(width: 8),
                              Text('Contactar por WhatsApp',
                                  style: TextStyle(
                                      color: const Color(0xFF25D366),
                                      fontWeight: FontWeight.w600,
                                      fontSize: 13)),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ──────────────────────────────────────────────────────────────
//  EQUIPMENT SHOWCASE mini-banner
// ──────────────────────────────────────────────────────────────
class _EquipmentShowcase extends StatelessWidget {
  final List<_EqItem> items = const [
    _EqItem(Icons.speaker, 'JBL SRX835P', 'S/. 250/día', Color(0xFF5B9CF5)),
    _EqItem(Icons.light_mode, 'Moving Head', 'S/. 150/día', Color(0xFFF5A623)),
    _EqItem(Icons.tv, 'Proyector Laser', 'S/. 380/día', Color(0xFF5DCA82)),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 82,
      child: Row(
        children: items.map((e) {
          return Expanded(
            child: Container(
              margin: EdgeInsets.only(right: e == items.last ? 0 : 8),
              decoration: BoxDecoration(
                color: AppTheme.bgCard,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                    color: e.color.withOpacity(0.2), width: 1),
              ),
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(e.icon, color: e.color, size: 22),
                  const Spacer(),
                  Text(e.nombre,
                      style: const TextStyle(
                          color: AppTheme.textPrimary,
                          fontSize: 10,
                          fontWeight: FontWeight.w600),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis),
                  Text(e.precio,
                      style: TextStyle(
                          color: e.color, fontSize: 10,
                          fontWeight: FontWeight.w700)),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _EqItem {
  final IconData icon;
  final String nombre, precio;
  final Color color;
  const _EqItem(this.icon, this.nombre, this.precio, this.color);
}

// ──────────────────────────────────────────────────────────────
//  TARJETA DE ROL
// ──────────────────────────────────────────────────────────────
class _RoleCard extends StatelessWidget {
  final IconData icon;
  final String title, subtitle, badge;
  final Color color;
  final VoidCallback onTap;

  const _RoleCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.badge,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppTheme.bgCard,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color.withOpacity(0.3), width: 1),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.08),
              blurRadius: 20,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Stack(
          children: [
            // Badge
            Positioned(
              top: 10, right: 10,
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(badge,
                    style: TextStyle(
                        color: color,
                        fontSize: 9,
                        fontWeight: FontWeight.w700)),
              ),
            ),
            // Contenido
            Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 50, height: 50,
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Icon(icon, color: color, size: 28),
                  ),
                  const Spacer(),
                  Text(title,
                      style: TextStyle(
                          color: AppTheme.textPrimary,
                          fontWeight: FontWeight.w700,
                          fontSize: 16)),
                  const SizedBox(height: 4),
                  Text(subtitle,
                      style: const TextStyle(
                          color: AppTheme.textSecondary,
                          fontSize: 11),
                      maxLines: 2),
                  const SizedBox(height: 8),
                  Row(children: [
                    Text('Ingresar',
                        style: TextStyle(
                            color: color,
                            fontSize: 12,
                            fontWeight: FontWeight.w600)),
                    const SizedBox(width: 4),
                    Icon(Icons.arrow_forward, color: color, size: 14),
                  ]),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
