// ============================================================================
//  lib/features/auth/data/datasources/biometric_datasource.dart
// ============================================================================
import 'package:local_auth/local_auth.dart';

abstract class BiometricDataSource {
  Future<bool> authenticate();
  Future<bool> isAvailable();
}

class BiometricDataSourceImpl implements BiometricDataSource {
  final LocalAuthentication _auth;
  BiometricDataSourceImpl(this._auth);

  @override
  Future<bool> isAvailable() => _auth.canCheckBiometrics;

  @override
  Future<bool> authenticate() => _auth.authenticate(
        localizedReason: 'Confirma tu identidad para acceder a AeeS',
        options: const AuthenticationOptions(
          biometricOnly: false,
          stickyAuth: true,
        ),
      );
}