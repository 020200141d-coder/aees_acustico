// ============================================================================
//  jefe_home_page.dart
//
//  HOME DEL JEFE DE OPERACIONES — enfocado en trabajo de campo.
//
//  A diferencia del admin (que ve el negocio completo), el jefe de operaciones
//  necesita responder preguntas operativas:
//   ¿Qué reservas hay hoy que debo atender?
//   ¿Qué equipos están en mal estado y debo revisar?
//   ¿Dónde está el evento de hoy?
//
//  Secciones:
//   - _DiaResumen: fecha actual, turno activo, estado del sistema
//   - Grid de acciones: Inventario / Fotografiar / Mapa / Entregas
//   - _ReservasActivasStream: reservas en estado 'confirmada' o 'activa' (límite 5)
//   - _EquiposCriticosStream: equipos en 'mantenimiento' o 'en_revision'
//
//  El acceso al Inventario completo (gestión de estados + QR) está en el
//  NavigationBar y también en el AppBar como acceso rápido.
// ============================================================================

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';

class JefeHomePage extends StatelessWidget {
  const JefeHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      appBar: AppBar(
        title: Row(children: [
          Image.asset('assets/logo/aeess.jpg', height: 32),
          const SizedBox(width: 8),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('AeeS Acústico',
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(color: AppTheme.primaryColor)),
            Row(children: [
              Container(
                  width: 7, height: 7,
                  decoration: const BoxDecoration(
                      color: AppTheme.secondaryColor,
                      shape: BoxShape.circle)),
              const SizedBox(width: 4),
              Text('Jefe de Operaciones',
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(color: AppTheme.secondaryColor)),
            ]),
          ]),
        ]),
        actions: [
          IconButton(
            icon: const Icon(Icons.inventory_2_outlined),
            tooltip: 'Inventario',
            onPressed: () => context.go('/inventario'),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async => await FirebaseAuth.instance.signOut(),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          // Estado del día
          _DiaResumen(),
          const SizedBox(height: 20),

          // Acciones rápidas
          Text('Acciones de operaciones',
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 10),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 1.4,
            children: [
              _OpCard(
                icon: Icons.inventory_2_outlined,
                title: 'Inventario',
                subtitle: 'Ver y actualizar estados',
                color: AppTheme.secondaryColor,
                onTap: () => context.go('/inventario'),
              ),
              _OpCard(
                icon: Icons.camera_alt_outlined,
                title: 'Fotografiar',
                subtitle: 'Estado de equipos',
                color: Colors.purple,
                onTap: () => context.go('/camara'),
              ),
              _OpCard(
                icon: Icons.map_outlined,
                title: 'Mapa',
                subtitle: 'Ubicación de eventos',
                color: Colors.teal,
                onTap: () => context.go('/ubicacion'),
              ),
              _OpCard(
                icon: Icons.local_shipping_outlined,
                title: 'Entregas',
                subtitle: 'Ver reservas activas',
                color: const Color(0xFF5B9CF5),
                onTap: () => context.go('/reservas'),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Reservas activas de hoy
          Text('Reservas activas hoy',
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 10),
          _ReservasActivasStream(),

          const SizedBox(height: 24),

          // Equipos en estado crítico
          Text('Equipos que necesitan atención',
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 10),
          _EquiposCriticosStream(),
        ]),
      ),
    );
  }
}

class _DiaResumen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final dias = ['Lunes', 'Martes', 'Miércoles', 'Jueves', 'Viernes', 'Sábado', 'Domingo'];
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1A1A0A), Color(0xFF0D1B2A)],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
            color: AppTheme.secondaryColor.withOpacity(0.3), width: 1),
      ),
      child: Row(children: [
        Container(
          width: 56, height: 56,
          decoration: BoxDecoration(
            color: AppTheme.secondaryColor.withOpacity(0.15),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('${now.day}',
                  style: const TextStyle(
                      color: AppTheme.secondaryColor,
                      fontWeight: FontWeight.w800,
                      fontSize: 20)),
              Text(
                ['ene','feb','mar','abr','may','jun','jul','ago','sep','oct','nov','dic'][now.month-1].toUpperCase(),
                style: const TextStyle(
                    color: AppTheme.textSecondary, fontSize: 10),
              ),
            ],
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(dias[now.weekday - 1],
                style: Theme.of(context).textTheme.titleMedium),
            Text('Turno activo — Jefe de Operaciones',
                style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: 6),
            Row(children: [
              _EstadoBadge('Almacén', AppTheme.successColor),
              const SizedBox(width: 6),
              _EstadoBadge('Sistema online', const Color(0xFF5B9CF5)),
            ]),
          ]),
        ),
      ]),
    );
  }
}

class _EstadoBadge extends StatelessWidget {
  final String label;
  final Color color;
  const _EstadoBadge(this.label, this.color);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(label,
          style: TextStyle(
              color: color, fontSize: 10, fontWeight: FontWeight.w600)),
    );
  }
}

class _OpCard extends StatelessWidget {
  final IconData icon;
  final String title, subtitle;
  final Color color;
  final VoidCallback onTap;
  const _OpCard({
    required this.icon,
    required this.title,
    required this.subtitle,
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
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withOpacity(0.25), width: 1),
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40, height: 40,
              decoration: BoxDecoration(
                color: color.withOpacity(0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 22),
            ),
            const Spacer(),
            Text(title,
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(fontWeight: FontWeight.w700)),
            Text(subtitle,
                style: Theme.of(context).textTheme.bodySmall,
                maxLines: 1,
                overflow: TextOverflow.ellipsis),
          ],
        ),
      ),
    );
  }
}

class _ReservasActivasStream extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('reservas')
          .where('estado', whereIn: ['confirmada', 'activa'])
          .limit(5)
          .snapshots(),
      builder: (ctx, snap) {
        final docs = snap.data?.docs ?? [];
        if (docs.isEmpty) {
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Center(
                child: Text('Sin reservas activas por ahora',
                    style: const TextStyle(color: AppTheme.textSecondary)),
              ),
            ),
          );
        }
        return Column(
          children: docs.map((doc) {
            final d = doc.data() as Map<String, dynamic>;
            final estado = d['estado'] ?? 'confirmada';
            final color = estado == 'activa'
                ? const Color(0xFF5B9CF5)
                : AppTheme.successColor;
            return Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: Container(
                  width: 40, height: 40,
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    estado == 'activa'
                        ? Icons.play_circle_outline
                        : Icons.check_circle_outline,
                    color: color, size: 22,
                  ),
                ),
                title: Text(d['clienteNombre'] ?? 'Cliente',
                    style: Theme.of(ctx).textTheme.bodyMedium
                        ?.copyWith(fontWeight: FontWeight.w600)),
                subtitle: Text(
                  d['equipoNombre'] ?? d['comboId'] ?? 'Equipo',
                  style: Theme.of(ctx).textTheme.bodySmall,
                ),
                trailing: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: color.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        estado == 'activa' ? 'ACTIVA' : 'CONFIRM.',
                        style: TextStyle(
                            color: color,
                            fontSize: 9,
                            fontWeight: FontWeight.w700),
                      ),
                    ),
                    Text(_fecha(d['fechaFin']),
                        style: const TextStyle(
                            color: AppTheme.textSecondary, fontSize: 9)),
                  ],
                ),
              ),
            );
          }).toList(),
        );
      },
    );
  }

  String _fecha(dynamic iso) {
    if (iso == null) return '-';
    try {
      final d = DateTime.parse(iso.toString());
      return '${d.day}/${d.month}';
    } catch (_) {
      return '-';
    }
  }
}

class _EquiposCriticosStream extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('equipos')
          .where('estado', whereIn: ['mantenimiento', 'en_revision'])
          .snapshots(),
      builder: (ctx, snap) {
        final docs = snap.data?.docs ?? [];
        if (docs.isEmpty) {
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(children: [
                const Icon(Icons.check_circle_outline,
                    color: AppTheme.successColor, size: 22),
                const SizedBox(width: 10),
                Text('Todos los equipos en buen estado',
                    style:
                        const TextStyle(color: AppTheme.textSecondary)),
              ]),
            ),
          );
        }
        return Column(
          children: docs.map((doc) {
            final d = doc.data() as Map<String, dynamic>;
            return Card(
              margin: const EdgeInsets.only(bottom: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(
                    color: AppTheme.warningColor.withOpacity(0.3)),
              ),
              child: ListTile(
                leading: const Icon(Icons.build_circle_outlined,
                    color: AppTheme.warningColor),
                title: Text(d['nombre'] ?? '',
                    style: Theme.of(ctx).textTheme.bodyMedium
                        ?.copyWith(fontWeight: FontWeight.w600)),
                subtitle: Text('Estado: ${d['estado'] ?? ''}',
                    style: const TextStyle(
                        color: AppTheme.warningColor, fontSize: 11)),
                trailing: Text(d['codigo'] ?? '',
                    style: const TextStyle(
                        color: AppTheme.textSecondary, fontSize: 11)),
              ),
            );
          }).toList(),
        );
      },
    );
  }
}
