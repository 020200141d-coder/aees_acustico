// ============================================================================
//  cliente_home_page.dart
//
//  HOME DEL CLIENTE — gestión de sus reservas y acceso al catálogo.
//
//  Flujo típico del cliente:
//   1. Ve sus reservas en estado 'pendiente_pago'
//   2. Hace el depósito del 50% al banco
//   3. Toca "Enviar comprobante" → WhatsApp al admin con mensaje pre-llenado
//   4. Admin confirma y cambia el estado a 'confirmada'
//   5. El día del evento, el estado cambia a 'activa'
//
//  Funcionalidades:
//   - Bienvenida personalizada con nombre y foto de perfil (Google/email)
//   - Stream de sus reservas (filtrado por clienteEmail)
//   - _ReservaClienteCard: muestra el estado con color + mensaje contextual
//   - FAB "Reservar" → NuevaReservaPage
//   - Botón WhatsApp en AppBar para consultas generales
//
//  Nota: las reservas se filtran por email porque es el identificador
//  más estable (el UID de Firebase cambia si el usuario borra y recrea su cuenta).
// ============================================================================

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/whatsapp_service.dart';

class ClienteHomePage extends ConsumerWidget {
  const ClienteHomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.go('/reservas/nueva'),
        backgroundColor: AppTheme.primaryColor,
        icon: const Icon(Icons.add, color: AppTheme.bgDark),
        label: const Text('Reservar',
            style: TextStyle(
                color: AppTheme.bgDark, fontWeight: FontWeight.w700)),
      ),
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
            Text(user?.displayName ?? user?.email ?? 'Cliente',
                style: Theme.of(context).textTheme.bodySmall,
                maxLines: 1,
                overflow: TextOverflow.ellipsis),
          ]),
        ]),
        actions: [
          IconButton(
            icon: const Icon(Icons.chat, color: Color(0xFF25D366)),
            tooltip: 'WhatsApp',
            onPressed: () => WhatsAppService.abrirChat(
                mensaje: '¡Hola! Soy cliente de AeeS y necesito ayuda.'),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async => await FirebaseAuth.instance.signOut(),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          // Bienvenida
          _WelcomeCard(user: user),
          const SizedBox(height: 20),

          // Acciones rápidas
          Row(children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () => context.go('/combos'),
                icon: const Icon(Icons.auto_awesome, size: 16),
                label: const Text('Ver combos'),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => context.go('/equipos'),
                icon: const Icon(Icons.speaker_outlined, size: 16),
                label: const Text('Catálogo'),
              ),
            ),
          ]),
          const SizedBox(height: 24),

          // Mis reservas
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('Mis reservas',
                style: Theme.of(context).textTheme.titleMedium),
            TextButton(
              onPressed: () => context.go('/reservas'),
              child: const Text('Ver todas →'),
            ),
          ]),
          const SizedBox(height: 8),

          StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance
                .collection('reservas')
                .where('clienteEmail', isEqualTo: user?.email ?? '')
                .orderBy('creadoEn', descending: true)
                .limit(5)
                .snapshots(),
            builder: (ctx, snap) {
              if (snap.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }
              final docs = snap.data?.docs ?? [];
              if (docs.isEmpty) {
                return _EmptyReservas();
              }
              return Column(
                children: docs.map((doc) {
                  final d = doc.data() as Map<String, dynamic>;
                  return _ReservaClienteCard(data: d);
                }).toList(),
              );
            },
          ),
        ]),
      ),
    );
  }
}

class _WelcomeCard extends StatelessWidget {
  final User? user;
  const _WelcomeCard({this.user});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppTheme.primaryColor.withOpacity(0.12),
            AppTheme.bgCard,
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
            color: AppTheme.primaryColor.withOpacity(0.2), width: 0.8),
      ),
      child: Row(children: [
        CircleAvatar(
          radius: 26,
          backgroundColor: AppTheme.primaryColor.withOpacity(0.15),
          backgroundImage:
              user?.photoURL != null ? NetworkImage(user!.photoURL!) : null,
          child: user?.photoURL == null
              ? const Icon(Icons.person,
                  color: AppTheme.primaryColor, size: 26)
              : null,
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('¡Hola, ${user?.displayName?.split(' ').first ?? 'Cliente'}!',
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(color: AppTheme.textPrimary)),
            const SizedBox(height: 2),
            Text(
              'Aquí puedes ver tus reservas y gestionar tus eventos.',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ]),
        ),
      ]),
    );
  }
}

class _EmptyReservas extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(children: [
          const Icon(Icons.calendar_month_outlined,
              size: 52, color: AppTheme.textSecondary),
          const SizedBox(height: 12),
          Text('Aún no tienes reservas',
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(color: AppTheme.textSecondary)),
          const SizedBox(height: 8),
          Text(
            'Explora nuestro catálogo y elige los equipos para tu próximo evento.',
            style: Theme.of(context).textTheme.bodySmall,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () => context.go('/combos'),
            icon: const Icon(Icons.auto_awesome, size: 16),
            label: const Text('Explorar combos'),
          ),
        ]),
      ),
    );
  }
}

class _ReservaClienteCard extends StatelessWidget {
  final Map<String, dynamic> data;
  const _ReservaClienteCard({required this.data});

  @override
  Widget build(BuildContext context) {
    final estado = data['estado'] ?? 'pendiente_pago';
    final total = _toDouble(data['total']);
    final adelanto = total * 0.5;

    final Color color;
    final String label, mensaje;
    final IconData icono;

    switch (estado) {
      case 'confirmada':
        color = AppTheme.successColor;
        label = '✅ CONFIRMADA';
        icono = Icons.check_circle_outline;
        mensaje = '¡Tu reserva está confirmada! Nos vemos el día del evento.';
        break;
      case 'activa':
        color = const Color(0xFF5B9CF5);
        label = '🎉 EN CURSO';
        icono = Icons.play_circle_outline;
        mensaje = '¡Tu evento está en curso! Que todo salga perfecto.';
        break;
      case 'devuelta':
        color = AppTheme.textSecondary;
        label = '✔ COMPLETADA';
        icono = Icons.done_all;
        mensaje = '¡Gracias por confiar en AeeS Acústico!';
        break;
      case 'cancelada':
        color = AppTheme.errorColor;
        label = '❌ CANCELADA';
        icono = Icons.cancel_outlined;
        mensaje = 'Reserva cancelada. Contáctanos para más información.';
        break;
      default:
        color = AppTheme.warningColor;
        label = '⏳ PENDIENTE PAGO';
        icono = Icons.pending_outlined;
        mensaje =
            'Para confirmar, deposita el 50% del total (S/. ${adelanto.toStringAsFixed(0)}) '
            'y envía el comprobante por WhatsApp.';
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: color.withOpacity(0.3), width: 1),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Icon(icono, color: color, size: 18),
            const SizedBox(width: 6),
            Text(label,
                style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.w600,
                    fontSize: 12)),
          ]),
          const SizedBox(height: 8),
          Text(
            (data['equipoNombre']?.toString().isNotEmpty ?? false)
                ? data['equipoNombre']
                : data['comboId'] ?? 'Equipo',
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          Row(children: [
            const Icon(Icons.calendar_today,
                size: 12, color: AppTheme.textSecondary),
            const SizedBox(width: 4),
            Text(
              '${_fecha(data['fechaInicio'])} → ${_fecha(data['fechaFin'])}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ]),
          const SizedBox(height: 8),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('S/. ${total.toStringAsFixed(0)}',
                  style: const TextStyle(
                      color: AppTheme.primaryColor,
                      fontWeight: FontWeight.w700,
                      fontSize: 17)),
              if (estado == 'pendiente_pago')
                Text('Adelanto 50%: S/. ${adelanto.toStringAsFixed(0)}',
                    style: const TextStyle(
                        color: AppTheme.warningColor, fontSize: 11)),
            ]),
            if (estado == 'pendiente_pago')
              ElevatedButton.icon(
                onPressed: () => WhatsAppService.abrirChat(
                  mensaje:
                      'Hola, soy ${data['clienteNombre']} y quiero enviar el comprobante '
                      'de mi reserva de ${data['equipoNombre'] ?? ''} '
                      'por S/. ${adelanto.toStringAsFixed(0)} (50%).',
                ),
                icon: const Icon(Icons.chat, size: 14),
                label: const Text('Enviar comprobante',
                    style: TextStyle(fontSize: 11)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF25D366),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 6),
                ),
              ),
          ]),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withOpacity(0.07),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(mensaje,
                style: TextStyle(color: color, fontSize: 12)),
          ),
        ]),
      ),
    );
  }

  double _toDouble(dynamic v) {
    if (v is int) return v.toDouble();
    if (v is double) return v;
    return double.tryParse('$v') ?? 0.0;
  }

  String _fecha(dynamic iso) {
    if (iso == null) return '-';
    try {
      final d = DateTime.parse(iso.toString());
      return '${d.day}/${d.month}/${d.year}';
    } catch (_) {
      return '-';
    }
  }
}
