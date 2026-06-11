// seed_users_service.dart — Crea cuentas de prueba en Firebase Auth + Firestore.
//
// AVISO TÉCNICO: Firebase client SDK no tiene Admin API; al crear un usuario
// con createUserWithEmailAndPassword el SDK firma automáticamente como ese
// usuario (comportamiento no evitable). Por eso hacemos signOut() después de
// cada creación. Al finalizar, el admin debe volver a iniciar sesión.
//
// Usuarios que crea:
//   jefe@aees.pe   /  Jefe1234   → rol: jefe_operaciones
//   cliente@aees.pe / Cliente1234 → rol: cliente
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class SeedUsersService {
  static const _usuarios = [
    _Def(
      email: 'jefe@aees.pe',
      pass: 'Jefe1234',
      nombre: 'Carlos Mendoza',
      rol: 'jefe_operaciones',
    ),
    _Def(
      email: 'cliente@aees.pe',
      pass: 'Cliente1234',
      nombre: 'María García',
      rol: 'cliente',
    ),
  ];

  static Future<List<UsuarioCreado>> crearUsuarios() async {
    final resultados = <UsuarioCreado>[];

    for (final def in _usuarios) {
      try {
        final cred = await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: def.email,
          password: def.pass,
        );
        await cred.user?.updateDisplayName(def.nombre);

        // Guardar documento de rol en Firestore para que app_router lo lea
        await FirebaseFirestore.instance
            .collection('usuarios')
            .doc(cred.user!.uid)
            .set({
          'uid': cred.user!.uid,
          'email': def.email,
          'nombre': def.nombre,
          'rol': def.rol,
          'creadoEn': FieldValue.serverTimestamp(),
        });

        // signOut necesario para poder crear el siguiente usuario
        await FirebaseAuth.instance.signOut();

        resultados.add(UsuarioCreado(
          email: def.email,
          pass: def.pass,
          nombre: def.nombre,
          rol: def.rol,
          yaExistia: false,
        ));
      } on FirebaseAuthException catch (e) {
        if (e.code == 'email-already-in-use') {
          // Usuario ya creado en una corrida anterior — no es error
          await FirebaseAuth.instance.signOut();
          resultados.add(UsuarioCreado(
            email: def.email,
            pass: def.pass,
            nombre: def.nombre,
            rol: def.rol,
            yaExistia: true,
          ));
        } else {
          rethrow;
        }
      }
    }

    return resultados;
  }
}

class UsuarioCreado {
  final String email, pass, nombre, rol;
  final bool yaExistia;
  const UsuarioCreado({
    required this.email,
    required this.pass,
    required this.nombre,
    required this.rol,
    required this.yaExistia,
  });
}

class _Def {
  final String email, pass, nombre, rol;
  const _Def({
    required this.email,
    required this.pass,
    required this.nombre,
    required this.rol,
  });
}
