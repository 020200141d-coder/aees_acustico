// login_page.dart — Pantalla de autenticación multi-método.
// Biometría: primero pregunta canCheckBiometrics Y isDeviceSupported para
// cubrir dispositivos donde el hardware existe pero no hay huellas registradas.
// Si la bio pasa pero no hay sesión activa, pide que primero haga login manual.
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:local_auth/local_auth.dart';
import '../../../../core/theme/app_theme.dart';

class LoginPage extends ConsumerStatefulWidget {
  final String? rolSolicitado;
  const LoginPage({super.key, this.rolSolicitado});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _emailCtrl = TextEditingController();
  final _passCtrl  = TextEditingController();
  final _localAuth = LocalAuthentication();

  bool _obscure        = true;
  bool _loading        = false;
  bool _loadingGoogle  = false;
  bool _modoRegistro   = false;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  // ── Etiqueta y color del rol seleccionado ──────────────────────
  String get _rolLabel {
    switch (widget.rolSolicitado) {
      case 'admin':           return 'Administrador';
      case 'jefe_operaciones': return 'Jefe de Operaciones';
      case 'cliente':         return 'Cliente';
      default:                return 'Usuario';
    }
  }

  Color get _rolColor {
    switch (widget.rolSolicitado) {
      case 'admin':            return AppTheme.primaryColor;
      case 'jefe_operaciones': return AppTheme.secondaryColor;
      default:                 return const Color(0xFF5B9CF5);
    }
  }

  IconData get _rolIcon {
    switch (widget.rolSolicitado) {
      case 'admin':            return Icons.shield_outlined;
      case 'jefe_operaciones': return Icons.build_circle_outlined;
      default:                 return Icons.person_outline;
    }
  }

  // ── Login con email/contraseña ─────────────────────────────────
  Future<void> _login() async {
    final email = _emailCtrl.text.trim();
    final pass  = _passCtrl.text.trim();
    if (email.isEmpty || pass.isEmpty) {
      _msg('Completa correo y contraseña', error: true);
      return;
    }
    setState(() => _loading = true);
    try {
      if (_modoRegistro) {
        await FirebaseAuth.instance.createUserWithEmailAndPassword(
            email: email, password: pass);
      } else {
        await FirebaseAuth.instance.signInWithEmailAndPassword(
            email: email, password: pass);
      }
    } on FirebaseAuthException catch (e) {
      _msg(_errMsg(e.code), error: true);
    } catch (e) {
      _msg('Error: $e', error: true);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  // ── Login con Google ───────────────────────────────────────────
  Future<void> _loginGoogle() async {
    setState(() => _loadingGoogle = true);
    try {
      final gUser = await GoogleSignIn().signIn();
      if (gUser == null) { setState(() => _loadingGoogle = false); return; }
      final gAuth = await gUser.authentication;
      final cred  = GoogleAuthProvider.credential(
        accessToken: gAuth.accessToken,
        idToken:     gAuth.idToken,
      );
      await FirebaseAuth.instance.signInWithCredential(cred);
    } catch (e) {
      _msg('Error Google: $e', error: true);
      if (mounted) setState(() => _loadingGoogle = false);
    }
  }

  // ── Login biométrico ───────────────────────────────────────────
  // Doble check: canCheckBiometrics cubre huellas/face enrolladas.
  // isDeviceSupported() cubre dispositivos con hardware pero sin huellas aún.
  // Con biometricOnly:false el sistema también acepta PIN como fallback.
  Future<void> _loginBio() async {
    try {
      final canCheck   = await _localAuth.canCheckBiometrics;
      final isSupported = await _localAuth.isDeviceSupported();

      if (!canCheck && !isSupported) {
        _msg('Biometría no disponible en este dispositivo', error: true);
        return;
      }

      if (!canCheck && isSupported) {
        // Hardware existe pero no hay huellas registradas
        _msg('Registra una huella en la configuración del sistema', error: true);
        return;
      }

      final autenticado = await _localAuth.authenticate(
        localizedReason: 'Usa tu huella o rostro para ingresar a AeeS',
        options: const AuthenticationOptions(
          biometricOnly: false,  // permite PIN como fallback
          stickyAuth: true,       // no cancela si el usuario cambia de app
        ),
      );

      if (autenticado && FirebaseAuth.instance.currentUser != null) {
        if (mounted) context.go('/home');
      } else if (autenticado) {
        _msg('Primero inicia sesión con correo o Google', error: true);
      }
    } catch (e) {
      _msg('Error biométrico: $e', error: true);
    }
  }

  String _errMsg(String code) {
    switch (code) {
      case 'user-not-found':       return 'No existe cuenta con ese correo';
      case 'wrong-password':       return 'Contraseña incorrecta';
      case 'invalid-credential':   return 'Correo o contraseña incorrectos';
      case 'invalid-email':        return 'Formato de correo inválido';
      case 'user-disabled':        return 'Cuenta deshabilitada';
      case 'too-many-requests':    return 'Demasiados intentos. Espera unos minutos';
      case 'email-already-in-use': return 'Ya existe una cuenta con ese correo';
      case 'weak-password':        return 'La contraseña debe tener al menos 6 caracteres';
      default:                     return 'Error al iniciar sesión ($code)';
    }
  }

  void _msg(String txt, {required bool error}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(txt),
      backgroundColor: error ? AppTheme.errorColor : AppTheme.successColor,
      duration: const Duration(seconds: 4),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final color = _rolColor;

    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
          child: Column(children: [
            const SizedBox(height: 8),

            // Botón volver
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: () => context.go('/roles'),
                icon: const Icon(Icons.arrow_back, size: 18),
                label: const Text('Cambiar acceso'),
                style: TextButton.styleFrom(
                    foregroundColor: AppTheme.textSecondary),
              ),
            ),
            const SizedBox(height: 8),

            // Logo con fallback
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                'assets/logo/aeess.jpg',
                height: 80,
                errorBuilder: (_, __, ___) => Container(
                  width: 80, height: 80,
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(Icons.speaker, color: color, size: 42),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Insignia de rol seleccionado
            if (widget.rolSolicitado != null) ...[
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: color.withOpacity(0.3)),
                ),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Icon(_rolIcon, color: color, size: 18),
                  const SizedBox(width: 8),
                  Text('Ingresando como $_rolLabel',
                      style: TextStyle(
                          color: color,
                          fontWeight: FontWeight.w600,
                          fontSize: 13)),
                ]),
              ),
              const SizedBox(height: 20),
            ] else
              const SizedBox(height: 20),

            // Tarjeta de formulario
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _modoRegistro ? 'Crear cuenta' : 'Bienvenido',
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              _modoRegistro
                                  ? 'Crea tu cuenta de cliente'
                                  : 'Ingresa con tu cuenta',
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                    ]),
                    const SizedBox(height: 20),

                    // Email
                    TextField(
                      controller: _emailCtrl,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        labelText: 'Correo electrónico',
                        hintText: 'tu@correo.com',
                        prefixIcon: Icon(Icons.email_outlined),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Contraseña
                    TextField(
                      controller: _passCtrl,
                      obscureText: _obscure,
                      textInputAction: TextInputAction.done,
                      onSubmitted: (_) => _login(),
                      decoration: InputDecoration(
                        labelText: 'Contraseña',
                        prefixIcon: const Icon(Icons.lock_outline),
                        suffixIcon: IconButton(
                          icon: Icon(_obscure
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined),
                          onPressed: () =>
                              setState(() => _obscure = !_obscure),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Botón principal
                    ElevatedButton(
                      onPressed: _loading ? null : _login,
                      child: _loading
                          ? const SizedBox(
                              height: 20, width: 20,
                              child: CircularProgressIndicator(
                                  strokeWidth: 2, color: Colors.white))
                          : Text(_modoRegistro ? 'Crear cuenta' : 'Ingresar'),
                    ),
                    const SizedBox(height: 10),

                    // Toggle login/registro
                    TextButton(
                      onPressed: () =>
                          setState(() => _modoRegistro = !_modoRegistro),
                      child: Text(
                        _modoRegistro
                            ? '¿Ya tienes cuenta? Iniciar sesión'
                            : '¿Nuevo cliente? Crear cuenta',
                        style: TextStyle(color: color, fontSize: 13),
                      ),
                    ),

                    const Row(children: [
                      Expanded(child: Divider()),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12),
                        child: Text('o',
                            style: TextStyle(color: AppTheme.textSecondary)),
                      ),
                      Expanded(child: Divider()),
                    ]),
                    const SizedBox(height: 12),

                    // Google
                    OutlinedButton.icon(
                      onPressed: _loadingGoogle ? null : _loginGoogle,
                      icon: _loadingGoogle
                          ? const SizedBox(
                              width: 18, height: 18,
                              child: CircularProgressIndicator(strokeWidth: 2))
                          : const Icon(Icons.g_mobiledata,
                              size: 26, color: Colors.red),
                      label: const Text('Continuar con Google'),
                    ),
                    const SizedBox(height: 8),

                    // Biometría
                    OutlinedButton.icon(
                      onPressed: _loginBio,
                      icon: const Icon(Icons.fingerprint),
                      label: const Text('Huella / Face ID'),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),
            // Datos demo visibles para el user
            if (widget.rolSolicitado == 'jefe_operaciones' ||
                widget.rolSolicitado == 'admin')
              _CredencialesDemo(rol: widget.rolSolicitado ?? ''),

            const SizedBox(height: 8),
            TextButton(
              onPressed: () => context.go('/'),
              child: const Text('¿Sin cuenta? Ver equipos sin registrarte →',
                  style: TextStyle(color: AppTheme.textSecondary, fontSize: 12)),
            ),
            const SizedBox(height: 16),
          ]),
        ),
      ),
    );
  }
}

// Recuadro de credenciales de demo — solo visible para roles internos
class _CredencialesDemo extends StatelessWidget {
  final String rol;
  const _CredencialesDemo({required this.rol});

  @override
  Widget build(BuildContext context) {
    final esJefe = rol == 'jefe_operaciones';
    final email  = esJefe ? 'jefe@aees.pe' : 'admin@aees.pe';
    final pass   = esJefe ? 'Jefe1234' : '(configura en Firebase)';
    final label  = esJefe ? 'Jefe de Operaciones demo' : 'Admin';
    final color  = esJefe ? AppTheme.secondaryColor : AppTheme.primaryColor;

    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: color.withOpacity(0.06),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.2), width: 0.8),
      ),
      child: Row(children: [
        Icon(Icons.info_outline, color: color, size: 18),
        const SizedBox(width: 8),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Cuenta demo — $label',
                style: TextStyle(
                    color: color, fontSize: 11, fontWeight: FontWeight.w600)),
            Text('$email  /  $pass',
                style: const TextStyle(
                    color: AppTheme.textPrimary,
                    fontSize: 12,
                    fontFamily: 'monospace')),
          ]),
        ),
      ]),
    );
  }
}
