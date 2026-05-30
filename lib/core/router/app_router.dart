// ============================================================================
//  lib/core/router/app_router.dart
//
//  ROUTER — AeeS Acústico
//  Patrón idéntico al curso (GoRouter + Riverpod redirect)
//
//  Rutas:
//   /           → splash / acceso libre (sin login)
//   /login      → login con email o biometría
//   /home       → dashboard principal (requiere auth)
//   /equipos    → inventario de equipos
//   /equipos/:id→ detalle del equipo
//   /combos     → configurador de combos IA
//   /reservas   → gestión de reservas/rental
//   /reservas/nueva → nueva reserva
//   /clientes   → listado de clientes
//   /clientes/:id → detalle cliente
//   /ubicacion  → mapa GPS de entregas (Lab 17)
//   /camara     → captura de fotos (Lab 18)
// ============================================================================

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/splash_page.dart';

import '../../features/equipos/presentation/pages/equipos_page.dart';
import '../../features/equipos/presentation/pages/equipo_detail_page.dart';

import '../../features/combos/presentation/pages/combos_page.dart';
import '../../features/combos/presentation/pages/combo_detail_page.dart';

import '../../features/reservas/presentation/pages/reservas_page.dart';
import '../../features/reservas/presentation/pages/nueva_reserva_page.dart';

import '../../features/clientes/presentation/pages/clientes_page.dart';
import '../../features/clientes/presentation/pages/cliente_detail_page.dart';

import '../../features/ubicacion/presentation/pages/ubicacion_page.dart';

import '../../features/camara/presentation/pages/camara_page.dart';

import '../providers/firebase_providers.dart';
import '../../features/home/presentation/pages/home_page.dart';

final navigatorKey = GlobalKey<NavigatorState>();

GoRouter createAppRouter(ProviderContainer container) {

  return GoRouter(
    navigatorKey:    navigatorKey,
    initialLocation: '/',

    /// -----------------------------------------------------------------------
    /// Redirect — mismo patrón del docente:
    ///  · Sin auth  → /login  (excepto / y /combos que son acceso libre)
    ///  · Con auth  → /home
    /// -----------------------------------------------------------------------
    refreshListenable: _AuthChangeNotifier(container),

    redirect: (context, state) {
      final authAsync = container.read(authStateProvider);
      final isLoading = authAsync.isLoading;
      final isAuth    = container.read(isAuthenticatedProvider);

      final location  = state.matchedLocation;

      // Rutas de acceso libre — no requieren login
      final rutasLibres = ['/', '/login', '/combos', '/equipos'];
      final esLibre = rutasLibres.any((r) => location.startsWith(r));

      if (isLoading) return null;

      // No autenticado y ruta protegida → login
      if (!isAuth && !esLibre) return '/login';

      // Autenticado y en login → dashboard
      if (isAuth && location == '/login') return '/home';

      return null;
    },

    routes: [

      /// =====================================================================
      /// SPLASH / ACCESO LIBRE
      /// =====================================================================
      GoRoute(
        path:    '/',
        name:    'splash',
        builder: (context, state) => const SplashPage(),
      ),

      /// =====================================================================
      /// LOGIN
      /// =====================================================================
      GoRoute(
        path:    '/login',
        name:    'login',
        builder: (context, state) => const LoginPage(),
      ),

      /// =====================================================================
      /// HOME / DASHBOARD  (requiere auth)
      /// =====================================================================
      GoRoute(
        path:    '/home',
        name:    'home',
        builder: (context, state) => const HomePage(),
      ),

      /// =====================================================================
      /// EQUIPOS — inventario
      /// =====================================================================
      GoRoute(
        path:    '/equipos',
        name:    'equipos',
        builder: (context, state) => const EquiposPage(),

        routes: [
          GoRoute(
            path: ':id',
            name: 'equipo-detail',
            builder: (context, state) {
              final id = state.pathParameters['id'] ?? '';
              return EquipoDetailPage(equipoId: id);
            },
          ),
        ],
      ),

      /// =====================================================================
      /// COMBOS — configurador de kits (acceso libre)
      /// =====================================================================
      GoRoute(
        path:    '/combos',
        name:    'combos',
        builder: (context, state) => const CombosPage(),

        routes: [
          GoRoute(
            path: ':id',
            name: 'combo-detail',
            builder: (context, state) {
              final id = state.pathParameters['id'] ?? '';
              return ComboDetailPage(comboId: id);
            },
          ),
        ],
      ),

      /// =====================================================================
      /// RESERVAS — rental con fechas
      /// =====================================================================
      GoRoute(
        path:    '/reservas',
        name:    'reservas',
        builder: (context, state) => const ReservasPage(),

        routes: [
          GoRoute(
            path:    'nueva',
            name:    'nueva-reserva',
            builder: (context, state) {
              // Puede recibir equipoId o comboId como query param
              final equipoId = state.uri.queryParameters['equipoId'];
              final comboId  = state.uri.queryParameters['comboId'];
              return NuevaReservaPage(
                equipoId: equipoId,
                comboId:  comboId,
              );
            },
          ),
        ],
      ),

      /// =====================================================================
      /// CLIENTES
      /// =====================================================================
      GoRoute(
        path:    '/clientes',
        name:    'clientes',
        builder: (context, state) => const ClientesPage(),

        routes: [
          GoRoute(
            path: ':id',
            name: 'cliente-detail',
            builder: (context, state) {
              final id = state.pathParameters['id'] ?? '';
              return ClienteDetailPage(clienteId: id);
            },
          ),
        ],
      ),

      /// =====================================================================
      /// UBICACIÓN / GPS  (Lab 17)
      /// =====================================================================
      GoRoute(
        path:    '/ubicacion',
        name:    'ubicacion',
        builder: (context, state) => const UbicacionPage(),
      ),

      /// =====================================================================
      /// CÁMARA  (Lab 18)
      /// =====================================================================
      GoRoute(
        path:    '/camara',
        name:    'camara',
        builder: (context, state) {
          // equipoId opcional — para asociar foto al equipo correcto
          final equipoId = state.uri.queryParameters['equipoId'];
          final tipo     = state.uri.queryParameters['tipo'] ?? 'catalogo';
          return CamaraPage(equipoId: equipoId, tipoFoto: tipo);
        },
      ),
    ],

    /// -----------------------------------------------------------------------
    /// ERROR PAGE — mismo patrón del docente
    /// -----------------------------------------------------------------------
    errorBuilder: (context, state) => Scaffold(
      appBar: AppBar(title: const Text('Página no encontrada')),
      body: Center(
        child: Text('Ruta no encontrada: ${state.uri}'),
      ),
    ),
  );
}

/// ===========================================================================
/// Convierte Stream Firebase → Listenable  (mismo patrón del docente)
/// ===========================================================================
class _AuthChangeNotifier extends ChangeNotifier {
  _AuthChangeNotifier(ProviderContainer container) {
    container.listen(
      authStateProvider,
      (_, __) => notifyListeners(),
    );
  }
}