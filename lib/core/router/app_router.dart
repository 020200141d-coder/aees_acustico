import 'package:firebase_auth/firebase_auth.dart';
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
import '../../features/home/presentation/pages/home_page.dart';
import '../providers/firebase_providers.dart';

final navigatorKey = GlobalKey<NavigatorState>();
final _shellKey    = GlobalKey<NavigatorState>();

GoRouter createAppRouter(ProviderContainer container) {
  return GoRouter(
    navigatorKey:    navigatorKey,
    initialLocation: '/',

    // Este es el mecanismo que detecta cambios de auth
    // y vuelve a evaluar el redirect
    refreshListenable: _FirebaseAuthNotifier(),

    redirect: (context, state) {
      // Leer el usuario directamente de Firebase
      final user     = FirebaseAuth.instance.currentUser;
      final isAuth   = user != null;
      final location = state.matchedLocation;

      // Rutas que no necesitan login
      final esPublica =
          location == '/' ||
          location == '/login' ||
          location.startsWith('/equipos') ||
          location.startsWith('/combos');

      // No autenticado intentando ruta protegida → login
      if (!isAuth && !esPublica) return '/login';

      // Autenticado en login o splash → home
      if (isAuth && (location == '/login' || location == '/')) {
        return '/home';
      }

      return null;
    },

    routes: [
      // ── PÚBLICAS ──────────────────────────────────────────
      GoRoute(
        path: '/',
        builder: (_, __) => const SplashPage(),
      ),
      GoRoute(
        path: '/login',
        builder: (_, __) => const LoginPage(),
      ),
      GoRoute(
        path: '/equipos',
        builder: (_, __) => const EquiposPage(),
        routes: [
          GoRoute(
            path: ':id',
            builder: (_, state) => EquipoDetailPage(
              equipoId: state.pathParameters['id'] ?? ''),
          ),
        ],
      ),
      GoRoute(
        path: '/combos',
        builder: (_, __) => const CombosPage(),
        routes: [
          GoRoute(
            path: ':id',
            builder: (_, state) => ComboDetailPage(
              comboId: state.pathParameters['id'] ?? ''),
          ),
        ],
      ),

      // ── SIN SHELL ─────────────────────────────────────────
      GoRoute(
        path: '/camara',
        builder: (_, state) => CamaraPage(
          equipoId: state.uri.queryParameters['equipoId'],
          tipoFoto: state.uri.queryParameters['tipo'] ?? 'catalogo',
        ),
      ),
      GoRoute(
        path: '/reservas/nueva',
        builder: (_, state) => NuevaReservaPage(
          equipoId: state.uri.queryParameters['equipoId'],
          comboId:  state.uri.queryParameters['comboId'],
        ),
      ),
      GoRoute(
        path: '/clientes/:id',
        builder: (_, state) => ClienteDetailPage(
          clienteId: state.pathParameters['id'] ?? ''),
      ),

      // ── CON SHELL (bottom nav) ────────────────────────────
      ShellRoute(
        navigatorKey: _shellKey,
        builder: (_, state, child) => _Shell(
          child:    child,
          location: state.matchedLocation,
        ),
        routes: [
          GoRoute(
            path: '/home',
            pageBuilder: (_, __) =>
                const NoTransitionPage(child: HomePage()),
          ),
          GoRoute(
            path: '/reservas',
            pageBuilder: (_, __) =>
                const NoTransitionPage(child: ReservasPage()),
          ),
          GoRoute(
            path: '/clientes',
            pageBuilder: (_, __) =>
                const NoTransitionPage(child: ClientesPage()),
          ),
          GoRoute(
            path: '/ubicacion',
            pageBuilder: (_, __) =>
                const NoTransitionPage(child: UbicacionPage()),
          ),
        ],
      ),
    ],

    errorBuilder: (_, state) => Scaffold(
      appBar: AppBar(title: const Text('Ruta no encontrada')),
      body: Center(child: Text('${state.uri}')),
    ),
  );
}

// ── Shell con bottom nav ─────────────────────────────────────────────────────
class _Shell extends StatelessWidget {
  final Widget child;
  final String location;
  const _Shell({required this.child, required this.location});

  int get _index {
    if (location.startsWith('/home'))      return 0;
    if (location.startsWith('/reservas'))  return 1;
    if (location.startsWith('/clientes'))  return 2;
    if (location.startsWith('/ubicacion')) return 3;
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) {
          const rutas = [
            '/home', '/reservas', '/clientes', '/ubicacion',
          ];
          context.go(rutas[i]);
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined), label: 'Inicio'),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month_outlined),
            label: 'Reservas'),
          BottomNavigationBarItem(
            icon: Icon(Icons.people_outline), label: 'Clientes'),
          BottomNavigationBarItem(
            icon: Icon(Icons.map_outlined), label: 'Mapa'),
        ],
      ),
    );
  }
}

// ── Notifier que escucha Firebase Auth y avisa al router ─────────────────────
class _FirebaseAuthNotifier extends ChangeNotifier {
  _FirebaseAuthNotifier() {
    // Cada vez que Firebase cambia el usuario, notificamos al router
    FirebaseAuth.instance.authStateChanges().listen((_) {
      notifyListeners();
    });
  }
}