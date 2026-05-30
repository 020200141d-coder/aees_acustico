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
import '../theme/app_theme.dart';

final navigatorKey = GlobalKey<NavigatorState>();
final _shellKey     = GlobalKey<NavigatorState>();

GoRouter createAppRouter(ProviderContainer container) {
  return GoRouter(
    navigatorKey:    navigatorKey,
    initialLocation: '/',
    refreshListenable: _AuthChangeNotifier(container),

    redirect: (context, state) {
      final authAsync = container.read(authStateProvider);
      final isLoading = authAsync.isLoading;
      final isAuth    = container.read(isAuthenticatedProvider);
      final location  = state.matchedLocation;
      final rutasLibres = ['/', '/login', '/combos', '/equipos'];
      final esLibre = rutasLibres.any((r) => location.startsWith(r));
      if (isLoading) return null;
      if (!isAuth && !esLibre) return '/login';
      if (isAuth && location == '/login') return '/home';
      return null;
    },

    routes: [
      // ── Rutas SIN shell (sin bottom nav)
      GoRoute(
        path: '/',
        name: 'splash',
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/equipos',
        name: 'equipos',
        builder: (context, state) => const EquiposPage(),
        routes: [
          GoRoute(
            path: ':id',
            name: 'equipo-detail',
            builder: (context, state) => EquipoDetailPage(
              equipoId: state.pathParameters['id'] ?? '',
            ),
          ),
        ],
      ),
      GoRoute(
        path: '/combos',
        name: 'combos',
        builder: (context, state) => const CombosPage(),
        routes: [
          GoRoute(
            path: ':id',
            name: 'combo-detail',
            builder: (context, state) => ComboDetailPage(
              comboId: state.pathParameters['id'] ?? '',
            ),
          ),
        ],
      ),
      GoRoute(
        path: '/camara',
        name: 'camara',
        builder: (context, state) => CamaraPage(
          equipoId: state.uri.queryParameters['equipoId'],
          tipoFoto: state.uri.queryParameters['tipo'] ?? 'catalogo',
        ),
      ),
      GoRoute(
        path: '/reservas/nueva',
        name: 'nueva-reserva',
        builder: (context, state) => NuevaReservaPage(
          equipoId: state.uri.queryParameters['equipoId'],
          comboId:  state.uri.queryParameters['comboId'],
        ),
      ),
      GoRoute(
        path: '/clientes/:id',
        name: 'cliente-detail',
        builder: (context, state) => ClienteDetailPage(
          clienteId: state.pathParameters['id'] ?? '',
        ),
      ),

      // ── Shell con bottom nav (páginas principales)
      ShellRoute(
        navigatorKey: _shellKey,
        builder: (context, state, child) =>
            _MainShell(child: child, location: state.matchedLocation),
        routes: [
          GoRoute(
            path: '/home',
            name: 'home',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: HomePage(),
            ),
          ),
          GoRoute(
            path: '/reservas',
            name: 'reservas',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: ReservasPage(),
            ),
          ),
          GoRoute(
            path: '/clientes',
            name: 'clientes',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: ClientesPage(),
            ),
          ),
          GoRoute(
            path: '/ubicacion',
            name: 'ubicacion',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: UbicacionPage(),
            ),
          ),
        ],
      ),
    ],

    errorBuilder: (context, state) => Scaffold(
      appBar: AppBar(title: const Text('Página no encontrada')),
      body: Center(child: Text('Ruta: ${state.uri}')),
    ),
  );
}

// ── Shell widget con bottom nav ──────────────────────────────────────────────
class _MainShell extends StatelessWidget {
  final Widget child;
  final String location;
  const _MainShell({required this.child, required this.location});

  int get _currentIndex {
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
        currentIndex: _currentIndex,
        onTap: (i) {
          const rutas = ['/home', '/reservas', '/clientes', '/ubicacion'];
          context.go(rutas[i]);
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined), label: 'Inicio'),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month_outlined), label: 'Reservas'),
          BottomNavigationBarItem(
            icon: Icon(Icons.people_outline), label: 'Clientes'),
          BottomNavigationBarItem(
            icon: Icon(Icons.map_outlined), label: 'Mapa'),
        ],
      ),
    );
  }
}

class _AuthChangeNotifier extends ChangeNotifier {
  _AuthChangeNotifier(ProviderContainer container) {
    container.listen(authStateProvider, (_, __) => notifyListeners());
  }
}