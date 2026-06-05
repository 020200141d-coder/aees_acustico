import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:local_auth/local_auth.dart';
import '../../../../core/theme/app_theme.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});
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

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    final email = _emailCtrl.text.trim();
    final pass  = _passCtrl.text.trim();
    if (email.isEmpty || pass.isEmpty) {
      _msg('Completa correo y contraseña', error: true);
      return;
    }
    setState(() => _loading = true);
    try {
      await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: pass);
      // GoRouter redirige automáticamente — no hace falta context.go
    } on FirebaseAuthException catch (e) {
      _msg(_errorMsg(e.code), error: true);
    } catch (e) {
      _msg('Error: $e', error: true);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _loginGoogle() async {
    setState(() => _loadingGoogle = true);
    try {
      final gUser = await GoogleSignIn().signIn();
      if (gUser == null) return;
      final gAuth = await gUser.authentication;
      final cred  = GoogleAuthProvider.credential(
        accessToken: gAuth.accessToken,
        idToken:     gAuth.idToken,
      );
      await FirebaseAuth.instance.signInWithCredential(cred);
      // GoRouter redirige automáticamente
    } catch (e) {
      _msg('Error Google: $e', error: true);
    } finally {
      if (mounted) setState(() => _loadingGoogle = false);
    }
  }

  Future<void> _loginBio() async {
    try {
      final ok = await _localAuth.canCheckBiometrics;
      if (!ok) { _msg('Biometría no disponible', error: true); return; }
      final auth = await _localAuth.authenticate(
        localizedReason: 'Confirma tu identidad para acceder a AeeS',
        options: const AuthenticationOptions(
            biometricOnly: false, stickyAuth: true),
      );
      if (auth && mounted) {
        if (FirebaseAuth.instance.currentUser != null) {
          context.go('/home');
        } else {
          _msg('Primero inicia sesión con correo o Google', error: true);
        }
      }
    } catch (e) {
      _msg('Error biométrico: $e', error: true);
    }
  }

  String _errorMsg(String code) {
    switch (code) {
      case 'user-not-found':     return 'Usuario no encontrado';
      case 'wrong-password':     return 'Contraseña incorrecta';
      case 'invalid-credential': return 'Correo o contraseña incorrectos';
      case 'invalid-email':      return 'Correo no válido';
      case 'too-many-requests':  return 'Demasiados intentos. Espera';
      default:                   return 'Error de autenticación';
    }
  }

  void _msg(String txt, {bool error = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(txt),
      backgroundColor:
          error ? AppTheme.errorColor : AppTheme.successColor,
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(children: [
            const SizedBox(height: 20),

            // Logo
            Image.asset('assets/logo/aeess.jpg', height: 100),
            const SizedBox(height: 8),
            Text('AeeS Acústico',
                style: Theme.of(context).textTheme.titleLarge
                    ?.copyWith(color: AppTheme.primaryColor)),
            Text('Soluciones Acústicas, Eléctricas y Electrónicas',
                style: Theme.of(context).textTheme.bodySmall,
                textAlign: TextAlign.center),
            const SizedBox(height: 32),

            // Card login
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Email
                    TextField(
                      controller: _emailCtrl,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        labelText: 'Correo electrónico',
                        hintText: 'usuario@correo.com',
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

                    // Botón ingresar
                    ElevatedButton(
                      onPressed: _loading ? null : _login,
                      child: _loading
                          ? const SizedBox(height: 20, width: 20,
                              child: CircularProgressIndicator(
                                  strokeWidth: 2, color: Colors.white))
                          : const Text('Ingresar'),
                    ),
                    const SizedBox(height: 16),

                    // Divider
                    Row(children: [
                      const Expanded(child: Divider()),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12),
                        child: Text('o continúa con',
                            style: Theme.of(context)
                                .textTheme.bodySmall),
                      ),
                      const Expanded(child: Divider()),
                    ]),
                    const SizedBox(height: 16),

                    // Google
                    OutlinedButton.icon(
                      onPressed:
                          _loadingGoogle ? null : _loginGoogle,
                      icon: _loadingGoogle
                          ? const SizedBox(width: 18, height: 18,
                              child: CircularProgressIndicator(
                                  strokeWidth: 2))
                          : const Icon(Icons.g_mobiledata,
                              size: 26, color: Colors.red),
                      label: const Text('Google'),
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
            const SizedBox(height: 16),

            // Sin cuenta
            Row(mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('¿Sin cuenta?',
                    style: Theme.of(context).textTheme.bodyMedium),
                TextButton(
                  onPressed: () => context.go('/'),
                  child: const Text('Ver equipos →'),
                ),
              ],
            ),
          ]),
        ),
      ),
    );
  }
}