// ============================================================================
//  home_page.dart
//
//  DISPATCHER DE ROLES — decide qué página Home mostrar según el rol.
//
//  Este widget NO dibuja nada propio. Es un enrutador de presentación:
//  observa el rol actual y muestra la página correspondiente.
//
//  Flujo:
//   loading → spinner "Cargando perfil..."
//   admin   → AdminDashboardPage  (4 tabs: Resumen, Reservas, Analytics, Config)
//   jefe    → JefeHomePage        (operaciones de campo: inventario, mapa, entregas)
//   cliente → ClienteHomePage     (reservas propias, catálogo, WhatsApp)
//   error   → ClienteHomePage     (fallback seguro, nunca romper la app)
//
//  La ruta '/home' existe dentro del ShellRoute, por lo que el NavigationBar
//  ya está presente. Este widget solo gestiona el "cuerpo" de la pantalla.
// ============================================================================

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/user_role_provider.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../admin/presentation/pages/admin_dashboard_page.dart';
import '../../../operaciones/presentation/pages/jefe_home_page.dart';
import '../../../cliente/presentation/pages/cliente_home_page.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // watch() → se reconstruye automáticamente si el rol cambia.
    // En la práctica el rol cambia solo al hacer logout + login con otra cuenta.
    final rolAsync = ref.watch(userRoleProvider);

    return rolAsync.when(
      // Mientras Firestore responde con el rol, mostramos un spinner amigable
      loading: () => const Scaffold(
        backgroundColor: AppTheme.bgDark,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(),
              SizedBox(height: 16),
              Text('Cargando perfil...',
                  style: TextStyle(color: AppTheme.textSecondary)),
            ],
          ),
        ),
      ),

      // Si Firestore lanza error (sin internet en primer login, etc.),
      // mostramos ClienteHomePage para que el usuario no quede bloqueado.
      error: (_, __) => const ClienteHomePage(),

      data: (rol) {
        switch (rol) {
          case UserRole.admin:
            return const AdminDashboardPage();
          case UserRole.jefeOperaciones:
            return const JefeHomePage();
          case UserRole.cliente:
          case UserRole.desconocido:
            return const ClienteHomePage();
        }
      },
    );
  }
}
