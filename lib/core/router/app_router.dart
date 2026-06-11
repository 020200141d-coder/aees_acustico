// ============================================================================
//  app_router.dart
//
//  NAVEGACIÓN GLOBAL — GoRouter con control de acceso por rol.
//
//  Árbol de rutas:
//   /               → SplashPage       (pública, catálogo visual)
//   /roles          → RoleSelectionPage (pública, selección de perfil)
//   /login          → LoginPage         (pública, acepta ?rol= como hint)
//   /equipos        → EquiposPage       (pública)
//   /equipos/:id    → EquipoDetailPage  (pública)
//   /combos         → CombosPage        (pública)
//   /combos/:id     → ComboDetailPage   (pública)
//   /camara         → CamaraPage        (auth, sin shell — pantalla completa)
//   /reservas/nueva → NuevaReservaPage  (auth, sin shell)
//   /clientes/:id   → ClienteDetailPage (auth, sin shell)
//   [ShellRoute]    → muestra NavigationBar según rol
//     /home         → HomePage (despachador → Admin/Jefe/Cliente según rol)
//     /reservas     → ReservasPage
//     /clientes     → ClientesPage
//     /ubicacion    → UbicacionPage
//     /inventario   → InventarioPage
//
//  Lógica de redirect:
//   - No autenticado + ruta protegida  → /roles  (no al /login directo)
//   - Autenticado + /login o /roles    → /home   (evita volver al login)
// ============================================================================

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/splash_page.dart';
import '../../features/auth/presentation/pages/role_selection_page.dart';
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
import '../../features/inventario/presentation/pages/inventario_page.dart';
import '../providers/user_role_provider.dart';

// navigatorKey: necesario para mostrar diálogos o snackbars desde fuera del árbol de widgets.
// _shellKey: key separada para el ShellRoute interno (evita conflictos con el navigator raíz).
final navigatorKey = GlobalKey<NavigatorState>();
final _shellKey    = GlobalKey<NavigatorState>();

GoRouter createAppRouter(ProviderContainer container) {
  return GoRouter(
    navigatorKey: navigatorKey,
    initialLocation: '/',

    // refreshListenable: cada vez que cambia el estado de auth de Firebase
    // (login, logout), GoRouter re-evalúa el redirect automáticamente.
    refreshListenable: _FirebaseAuthNotifier(),

    redirect: (context, state) {
      final user     = FirebaseAuth.instance.currentUser;
      final isAuth   = user != null;
      final location = state.matchedLocation;

      // Rutas accesibles sin autenticación: landing, roles, login y catálogo público.
      final esPublica = location == '/' ||
          location == '/roles' ||
          location == '/login' ||
          location.startsWith('/equipos') ||
          location.startsWith('/combos');

      // Ruta protegida sin login → mandamos a /roles (no directo al login)
      // porque /roles muestra el showcase visual antes de pedir credenciales.
      if (!isAuth && !esPublica) return '/roles';

      // Si ya está autenticado y vuelve a /login o /roles, redirigir a /home.
      if (isAuth && (location == '/login' || location == '/roles')) {
        return '/home';
      }
      return null; // null = no hay redirección, continuar normalmente
    },

    routes: [
      // ── RUTAS PÚBLICAS ────────────────────────────────────────────────────
      GoRoute(path: '/',      builder: (_, __) => const SplashPage()),
      GoRoute(path: '/roles', builder: (_, __) => const RoleSelectionPage()),
      GoRoute(
        path: '/login',
        // El parámetro ?rol= es un hint visual en LoginPage (badge de rol)
        // No es seguridad — el rol real se lee de Firestore después del login.
        builder: (_, s) => LoginPage(
          rolSolicitado: s.uri.queryParameters['rol'],
        ),
      ),

      // Catálogo público — visible sin cuenta para captar clientes
      GoRoute(
        path: '/equipos',
        builder: (_, __) => const EquiposPage(),
        routes: [
          GoRoute(
            path: ':id',
            builder: (_, s) =>
                EquipoDetailPage(equipoId: s.pathParameters['id'] ?? ''),
          ),
        ],
      ),
      GoRoute(
        path: '/combos',
        builder: (_, __) => const CombosPage(),
        routes: [
          GoRoute(
            path: ':id',
            builder: (_, s) =>
                ComboDetailPage(comboId: s.pathParameters['id'] ?? ''),
          ),
        ],
      ),

      // ── RUTAS AUTH SIN SHELL (pantalla completa, sin NavigationBar) ───────
      GoRoute(
        path: '/camara',
        // equipoId y tipo se usan para etiquetar la foto en Firestore Storage
        builder: (_, s) => CamaraPage(
          equipoId: s.uri.queryParameters['equipoId'],
          tipoFoto: s.uri.queryParameters['tipo'] ?? 'catalogo',
        ),
      ),
      GoRoute(
        path: '/reservas/nueva',
        // Si viene desde un equipo o combo, pre-llena el formulario de reserva
        builder: (_, s) => NuevaReservaPage(
          equipoId: s.uri.queryParameters['equipoId'],
          comboId:  s.uri.queryParameters['comboId'],
        ),
      ),
      GoRoute(
        path: '/clientes/:id',
        builder: (_, s) =>
            ClienteDetailPage(clienteId: s.pathParameters['id'] ?? ''),
      ),

      // ── SHELL AUTENTICADO ─────────────────────────────────────────────────
      // ShellRoute envuelve todas las rutas internas con _Shell,
      // que dibuja el NavigationBar dinámico según el rol del usuario.
      ShellRoute(
        navigatorKey: _shellKey,
        builder: (_, s, child) =>
            _Shell(child: child, location: s.matchedLocation),
        routes: [
          GoRoute(
            path: '/home',
            // NoTransitionPage: elimina la animación entre tabs (sensación nativa)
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
          GoRoute(
            path: '/inventario',
            pageBuilder: (_, __) =>
                const NoTransitionPage(child: InventarioPage()),
          ),
        ],
      ),
    ],

    errorBuilder: (_, s) => Scaffold(
      appBar: AppBar(title: const Text('Página no encontrada')),
      body: Center(child: Text('Ruta: ${s.uri}')),
    ),
  );
}

// ─────────────────────────────────────────────────────────────────────────────
//  _Shell — Scaffold con NavigationBar dinámico por rol
//
//  Patrón: ConsumerWidget que observa userRoleProvider.
//  Cuando el rol carga, construye el NavigationBar correcto para ese rol.
//  Mientras carga, muestra el NavigationBar de cliente (fallback seguro).
// ─────────────────────────────────────────────────────────────────────────────
class _Shell extends ConsumerWidget {
  final Widget child;
  final String location; // ruta actual, para resaltar el tab activo
  const _Shell({required this.child, required this.location});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rolAsync = ref.watch(userRoleProvider);
    return rolAsync.when(
      data:    (rol) => _buildScaffold(context, rol),
      loading: ()    => _buildScaffold(context, UserRole.cliente), // fallback mientras carga
      error:   (_, __) => _buildScaffold(context, UserRole.cliente),
    );
  }

  Widget _buildScaffold(BuildContext context, UserRole rol) {
    final cfg = _navConfigFor(rol);

    // Buscamos qué índice corresponde a la ruta actual.
    // startsWith en lugar de == porque /equipos/abc-123 también debe resaltar "Catálogo"
    int idx = cfg.routes.indexWhere((r) => location.startsWith(r));
    if (idx < 0) idx = 0; // si no se encontró (raro), seleccionamos el primero

    return Scaffold(
      body: child, // aquí se renderiza la página de GoRouter
      bottomNavigationBar: NavigationBar(
        selectedIndex: idx,
        // Al tocar un tab, navegamos a la ruta raíz de ese tab (no push, sino go)
        onDestinationSelected: (i) => context.go(cfg.routes[i]),
        destinations: cfg.destinations,
        backgroundColor: const Color(0xFF0B1929),
        indicatorColor: const Color(0xFFF5A623).withOpacity(0.2),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        height: 64,
      ),
    );
  }

  // Cada rol tiene su propio conjunto de rutas y destinos visuales.
  // Al cambiar de rol (raro, requiere logout + login) se actualiza automáticamente.
  _NavCfg _navConfigFor(UserRole rol) {
    switch (rol) {
      case UserRole.admin:
        // Admin: Dashboard central + Reservas + Inventario + Clientes
        return _NavCfg(
          routes: ['/home', '/reservas', '/inventario', '/clientes'],
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.dashboard_outlined),
              selectedIcon: Icon(Icons.dashboard),
              label: 'Dashboard',
            ),
            NavigationDestination(
              icon: Icon(Icons.calendar_month_outlined),
              selectedIcon: Icon(Icons.calendar_month),
              label: 'Reservas',
            ),
            NavigationDestination(
              icon: Icon(Icons.inventory_2_outlined),
              selectedIcon: Icon(Icons.inventory_2),
              label: 'Inventario',
            ),
            NavigationDestination(
              icon: Icon(Icons.people_outline),
              selectedIcon: Icon(Icons.people),
              label: 'Clientes',
            ),
          ],
        );

      case UserRole.jefeOperaciones:
        // Jefe de Operaciones: orientado al trabajo de campo (inventario + mapa + entregas)
        return _NavCfg(
          routes: ['/home', '/inventario', '/ubicacion', '/reservas'],
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'Inicio',
            ),
            NavigationDestination(
              icon: Icon(Icons.inventory_2_outlined),
              selectedIcon: Icon(Icons.inventory_2),
              label: 'Inventario',
            ),
            NavigationDestination(
              icon: Icon(Icons.map_outlined),
              selectedIcon: Icon(Icons.map),
              label: 'Mapa',
            ),
            NavigationDestination(
              icon: Icon(Icons.local_shipping_outlined),
              selectedIcon: Icon(Icons.local_shipping),
              label: 'Entregas',
            ),
          ],
        );

      default: // cliente (y desconocido como fallback)
        // Cliente: catálogo visual para explorar y reservar
        return _NavCfg(
          routes: ['/home', '/equipos', '/combos', '/reservas'],
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'Inicio',
            ),
            NavigationDestination(
              icon: Icon(Icons.speaker_outlined),
              selectedIcon: Icon(Icons.speaker),
              label: 'Catálogo',
            ),
            NavigationDestination(
              icon: Icon(Icons.auto_awesome_outlined),
              selectedIcon: Icon(Icons.auto_awesome),
              label: 'Combos',
            ),
            NavigationDestination(
              icon: Icon(Icons.calendar_month_outlined),
              selectedIcon: Icon(Icons.calendar_month),
              label: 'Reservas',
            ),
          ],
        );
    }
  }
}

// DTO simple que agrupa rutas y destinos del NavigationBar para un rol.
// Se separa de _Shell para que _navConfigFor() sea fácil de leer y modificar.
class _NavCfg {
  final List<String> routes;
  final List<NavigationDestination> destinations;
  _NavCfg({required this.routes, required this.destinations});
}

// Puente entre Firebase Auth y GoRouter.
// ChangeNotifier que escucha el stream de authStateChanges y notifica a GoRouter
// para que re-evalúe el redirect cuando el usuario hace login o logout.
class _FirebaseAuthNotifier extends ChangeNotifier {
  _FirebaseAuthNotifier() {
    FirebaseAuth.instance.authStateChanges().listen((_) => notifyListeners());
  }
}
