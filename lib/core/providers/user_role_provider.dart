// ============================================================================
//  user_role_provider.dart
//
//  SISTEMA DE ROLES — corazón del control de acceso en AeeS Acústico.
//
//  Flujo de lectura del rol:
//   1. Se verifica si hay un usuario autenticado en Firebase Auth.
//   2. Se busca su documento en Firestore: usuarios/{uid}
//   3. Si el documento no existe (primer login), se crea automáticamente
//      con rol 'cliente' para que el usuario pueda usar la app de inmediato.
//   4. El valor del campo 'rol' en Firestore determina el enum UserRole.
//
//  Para cambiar el rol de un usuario a admin o jefe_operaciones,
//  el administrador debe editar el campo 'rol' en Firestore Console
//  o desde la pantalla de Clientes → Detalle.
// ============================================================================

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Los 4 roles posibles del sistema.
// 'desconocido' se usa cuando el usuario está autenticado pero su rol
// no coincide con ninguno conocido (caso raro de datos corruptos).
enum UserRole { admin, jefeOperaciones, cliente, desconocido }

// FutureProvider: se ejecuta UNA VEZ por sesión y retorna el rol.
// Al hacer signOut() → signIn(), GoRouter llama refreshListenable
// y Riverpod invalida el provider, recargando el rol del nuevo usuario.
final userRoleProvider = FutureProvider<UserRole>((ref) async {
  final user = FirebaseAuth.instance.currentUser;
  // Sin usuario autenticado → rol mínimo para no romper widgets que lo esperan
  if (user == null) return UserRole.desconocido;

  try {
    final doc = await FirebaseFirestore.instance
        .collection('usuarios')
        .doc(user.uid)  // El UID de Firebase Auth es la llave primaria del documento
        .get();

    // Auto-provisión: si es el primer login, creamos el documento con rol cliente.
    // Esto evita que el admin tenga que crear manualmente cada usuario nuevo.
    if (!doc.exists) {
      await FirebaseFirestore.instance
          .collection('usuarios')
          .doc(user.uid)
          .set({
        'uid': user.uid,
        'email': user.email ?? '',
        'nombre': user.displayName ?? user.email ?? 'Usuario',
        'rol': 'cliente',  // rol por defecto — seguro para nuevos registros
        'creadoEn': DateTime.now().toIso8601String(),
      });
      return UserRole.cliente;
    }

    // Mapeamos el string de Firestore al enum tipado.
    // Firestore guarda 'jefe_operaciones' (snake_case) pero el enum usa camelCase.
    final rol = doc.data()?['rol'] ?? '';
    if (rol == 'admin') return UserRole.admin;
    if (rol == 'jefe_operaciones') return UserRole.jefeOperaciones;
    if (rol == 'cliente') return UserRole.cliente;
    return UserRole.cliente;  // fallback seguro ante valores inesperados
  } catch (_) {
    // Si Firestore falla (sin conexión), degradamos a cliente sin romper la app.
    return UserRole.cliente;
  }
});

// Extensión de conveniencia para no escribir comparaciones largas en la UI.
// Uso: if (rol.esAdmin) { ... }   en lugar de   if (rol == UserRole.admin) { ... }
extension UserRoleX on UserRole {
  // Etiqueta legible para mostrar en pantalla (badge de rol, configuración, etc.)
  String get label {
    switch (this) {
      case UserRole.admin:
        return 'Administrador';
      case UserRole.jefeOperaciones:
        return 'Jefe de Operaciones';
      case UserRole.cliente:
        return 'Cliente';
      case UserRole.desconocido:
        return 'Invitado';
    }
  }

  bool get esAdmin => this == UserRole.admin;
  bool get esJefe  => this == UserRole.jefeOperaciones;

  // esAdminOJefe: se usa para mostrar controles de edición en InventarioPage.
  // Tanto admin como jefe pueden cambiar estados de equipos, pero solo admin puede eliminar.
  bool get esAdminOJefe =>
      this == UserRole.admin || this == UserRole.jefeOperaciones;
}
