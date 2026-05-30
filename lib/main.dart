// ============================================================================
//  lib/main.dart
//
//  AeeS Acústico — Punto de entrada
//  Soluciones Acústicas, Eléctricas y Electrónicas
//
//  Patrón idéntico al curso (Lab 15–18):
//   1. WidgetsFlutterBinding.ensureInitialized()
//   2. Firebase.initializeApp()
//   3. sqfliteFfiInit()  (soporte desktop/tests)
//   4. di.init()         → get_it registra todo
//   5. runApp( UncontrolledProviderScope )
// ============================================================================

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'core/di/injection_container.dart' as di;
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'firebase_options.dart';

Future<void> main() async {

  // 1 ── Inicializar Flutter engine
  WidgetsFlutterBinding.ensureInitialized();

  // 2 ── Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // 3 ── SQLite FFI (soporte desktop y tests — mismo que el curso)
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;

  // 4 ── Registrar dependencias con get_it
  await di.init();

  // 5 ── Lanzar app con Riverpod
  runApp(const AeesApp());
}

// ============================================================================
//  ROOT WIDGET
// ============================================================================
class AeesApp extends StatelessWidget {
  const AeesApp({super.key});

  @override
  Widget build(BuildContext context) {

    // UncontrolledProviderScope — mismo patrón del docente
    // Permite acceder al ProviderContainer desde el router
    final container = ProviderContainer();

    return UncontrolledProviderScope(
      container: container,
      child: MaterialApp.router(
        title:        'AeeS Acústico',
        debugShowCheckedModeBanner: false,

        // Tema oscuro como principal (paleta del logo)
        theme:      AppTheme.lightTheme,
        darkTheme:  AppTheme.darkTheme,
        themeMode:  ThemeMode.dark,

        // Router con GoRouter + redirect de auth
        routerConfig: createAppRouter(container),
      ),
    );
  }
}