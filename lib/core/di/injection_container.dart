import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:local_auth/local_auth.dart';

import '../network/dio_client.dart';
import '../database/app_database.dart';
import '../security/secure_storage_service.dart';
import '../database/daos/sync_queue_dao.dart';
import '../database/daos/location_history_dao.dart';
import '../sync/sync_service.dart';
import '../providers/firebase_providers.dart';

// EQUIPOS
import '../../features/equipos/data/datasources/equipo_remote_datasource.dart';
import '../../features/equipos/data/datasources/equipo_local_datasource.dart';
import '../../features/equipos/data/repositories/equipo_repository_impl.dart';
import '../../features/equipos/domain/repositories/equipo_repository.dart';
import '../../features/equipos/domain/usecases/get_equipos_usecase.dart';
import '../../features/equipos/domain/usecases/get_equipo_detail_usecase.dart';
import '../../features/equipos/domain/usecases/search_equipos_usecase.dart';
import '../../features/equipos/domain/usecases/get_equipos_disponibles_usecase.dart';

// COMBOS
import '../../features/combos/data/datasources/combo_remote_datasource.dart';
import '../../features/combos/data/repositories/combo_repository_impl.dart';
import '../../features/combos/domain/repositories/combo_repository.dart';
import '../../features/combos/domain/usecases/get_combos_usecase.dart';
import '../../features/combos/domain/usecases/get_combo_por_evento_usecase.dart';

// RESERVAS
import '../../features/reservas/data/datasources/reserva_remote_datasource.dart';
import '../../features/reservas/data/datasources/reserva_local_datasource.dart';
import '../../features/reservas/data/repositories/reserva_repository_impl.dart';
import '../../features/reservas/domain/repositories/reserva_repository.dart';
import '../../features/reservas/domain/usecases/crear_reserva_usecase.dart';
import '../../features/reservas/domain/usecases/get_reservas_usecase.dart';

// CLIENTES
import '../../features/clientes/data/datasources/cliente_remote_datasource.dart';
import '../../features/clientes/data/datasources/cliente_local_datasource.dart';
import '../../features/clientes/data/repositories/cliente_repository_impl.dart';
import '../../features/clientes/domain/repositories/cliente_repository.dart';
import '../../features/clientes/domain/usecases/get_clientes_usecase.dart';
import '../../features/clientes/domain/usecases/crear_cliente_usecase.dart';

// AUTH
import '../../features/auth/data/datasources/auth_remote_datasource.dart';
import '../../features/auth/data/datasources/auth_local_datasource.dart';
import '../../features/auth/data/datasources/biometric_datasource.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/login_usecase.dart';
import '../../features/auth/domain/usecases/logout_usecase.dart';
import '../../features/auth/domain/usecases/get_current_user_usecase.dart';
import '../../features/auth/domain/usecases/authenticate_biometric_usecase.dart';
import '../../features/auth/data/datasources/firebase_auth_datasource.dart';
import '../../features/auth/data/repositories/firebase_auth_repository_impl.dart';
import '../../features/auth/domain/repositories/firebase_auth_repository.dart';
import '../../features/auth/domain/usecases/firebase_auth_usecases.dart';

// UBICACION
import '../../features/ubicacion/data/datasources/ubicacion_datasource.dart';
import '../../features/ubicacion/data/repositories/ubicacion_repository_impl.dart';
import '../../features/ubicacion/domain/repositories/ubicacion_repository.dart';
import '../../features/ubicacion/domain/usecases/get_ubicacion_actual_usecase.dart';
import '../../features/ubicacion/domain/usecases/watch_ubicacion_usecase.dart';

// CAMARA
import '../../features/camara/data/datasources/camara_datasource.dart';
import '../../features/camara/data/repositories/camara_repository_impl.dart';
import '../../features/camara/domain/repositories/camara_repository.dart';
import '../../features/camara/domain/usecases/tomar_foto_usecase.dart';
import '../../features/camara/domain/usecases/elegir_de_galeria_usecase.dart';

final sl = GetIt.instance;

Future<void> init() async {
  final database = AppDatabase();
  sl.registerSingleton<AppDatabase>(database);

  sl.registerLazySingleton<Dio>(() => DioClient.createDio());
  sl.registerLazySingleton<Connectivity>(() => Connectivity());
  sl.registerLazySingleton<LocalAuthentication>(() => LocalAuthentication());
  sl.registerSingleton<SecureStorageService>(SecureStorageService());

  sl.registerLazySingleton<SyncQueueDao>(
      () => SyncQueueDao(sl<AppDatabase>()));
  sl.registerLazySingleton<LocationHistoryDao>(
      () => LocationHistoryDao(sl<AppDatabase>()));
  sl.registerLazySingleton<SyncService>(() => SyncService(
      db: sl<AppDatabase>(), syncQueueDao: sl<SyncQueueDao>()));

  // EQUIPOS
  sl.registerLazySingleton<EquipoRemoteDataSource>(
      () => EquipoRemoteDataSourceImpl(client: sl<Dio>()));
  sl.registerLazySingleton<EquipoLocalDataSource>(
      () => EquipoLocalDataSourceImpl(null));
  sl.registerLazySingleton<EquipoRepository>(() => EquipoRepositoryImpl(
      remoteDataSource: sl(), localDataSource: sl()));
  sl.registerFactory(() => GetEquiposUseCase(repository: sl()));
  sl.registerFactory(() => GetEquipoDetailUseCase(repository: sl()));
  sl.registerFactory(() => SearchEquiposUseCase(repository: sl()));
  sl.registerFactory(() => GetEquiposDisponiblesUseCase(repository: sl()));

  // COMBOS
  sl.registerLazySingleton<ComboRemoteDataSource>(
      () => ComboRemoteDataSourceImpl(client: sl<Dio>()));
  sl.registerLazySingleton<ComboRepository>(
      () => ComboRepositoryImpl(remoteDataSource: sl()));
  sl.registerFactory(() => GetCombosUseCase(repository: sl()));
  sl.registerFactory(() => GetComboPorEventoUseCase(repository: sl()));

  // RESERVAS
  sl.registerLazySingleton<ReservaRemoteDataSource>(
      () => ReservaRemoteDataSourceImpl(client: sl<Dio>()));
  sl.registerLazySingleton<ReservaLocalDataSource>(
      () => ReservaLocalDataSourceImpl(database: sl<AppDatabase>()));
  sl.registerLazySingleton<ReservaRepository>(() => ReservaRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
      syncQueueDao: sl(),
      connectivity: sl(),
      syncService: sl()));
  sl.registerFactory(() => CrearReservaUseCase(repository: sl()));
  sl.registerFactory(() => GetReservasUseCase(repository: sl()));
  sl.registerFactory(() => GetReservasActivasUseCase(repository: sl()));
  sl.registerFactory(() => CancelarReservaUseCase(repository: sl()));

  // CLIENTES
  sl.registerLazySingleton<ClienteRemoteDataSource>(
      () => ClienteRemoteDataSourceImpl(client: sl<Dio>()));
  sl.registerLazySingleton<ClienteLocalDataSource>(
      () => ClienteLocalDataSourceImpl(database: sl<AppDatabase>()));
  sl.registerLazySingleton<ClienteRepository>(() => ClienteRepositoryImpl(
      remoteDataSource: sl(), localDataSource: sl()));
  sl.registerFactory(() => GetClientesUseCase(repository: sl()));
  sl.registerFactory(() => CrearClienteUseCase(repository: sl()));

  // AUTH
  sl.registerLazySingleton<AuthRemoteDataSource>(
      () => AuthRemoteDataSourceImpl(client: sl<Dio>()));
  sl.registerLazySingleton<AuthLocalDataSource>(
      () => AuthLocalDataSourceImpl(database: sl<AppDatabase>()));
  sl.registerLazySingleton<BiometricDataSource>(
      () => BiometricDataSourceImpl(sl<LocalAuthentication>()));
  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
      biometricDataSource: sl()));
  sl.registerFactory(() => LoginUseCase(repository: sl()));
  sl.registerFactory(() => LogoutUseCase(repository: sl()));
  sl.registerFactory(() => GetCurrentUserUseCase(repository: sl()));
  sl.registerFactory(
      () => AuthenticateBiometricUseCase(sl<AuthRepository>()));
  sl.registerLazySingleton<FirebaseAuthDataSource>(
      () => FirebaseAuthDataSourceImpl());
  sl.registerLazySingleton<FirebaseAuthRepository>(
      () => FirebaseAuthRepositoryImpl(dataSource: sl()));
  sl.registerFactory(() => SignInWithGoogleUseCase(repository: sl()));
  sl.registerFactory(() => FirebaseSignOutUseCase(repository: sl()));

  // UBICACION
  sl.registerLazySingleton<UbicacionDataSource>(() =>
      UbicacionDataSourceImpl(historyDao: sl<LocationHistoryDao>()));
  sl.registerLazySingleton<UbicacionRepository>(
      () => UbicacionRepositoryImpl(sl<UbicacionDataSource>()));
  sl.registerFactory(
      () => GetUbicacionActualUseCase(sl<UbicacionRepository>()));
  sl.registerFactory(
      () => WatchUbicacionUseCase(sl<UbicacionRepository>()));
  sl.registerFactory(
      () => RegistrarEntregaUseCase(sl<UbicacionRepository>()));

  // CAMARA
  sl.registerLazySingleton<CamaraDataSource>(
      () => CamaraDataSourceImpl());
  sl.registerLazySingleton<CamaraRepository>(
      () => CamaraRepositoryImpl(sl<CamaraDataSource>()));
  sl.registerFactory(() => TomarFotoUseCase(sl<CamaraRepository>()));
  sl.registerFactory(
      () => ElegirDeGaleriaUseCase(sl<CamaraRepository>()));
}