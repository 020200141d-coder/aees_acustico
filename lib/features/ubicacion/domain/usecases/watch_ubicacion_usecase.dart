import 'package:geolocator/geolocator.dart';
import '../repositories/ubicacion_repository.dart';

class WatchUbicacionUseCase {
  final UbicacionRepository repository;
  WatchUbicacionUseCase(this.repository);
  Stream<Position> call() => repository.watchUbicacion();
}

class RegistrarEntregaUseCase {
  final UbicacionRepository repository;
  RegistrarEntregaUseCase(this.repository);
  Future<dynamic> call(String reservaId, double lat, double lng) =>
      repository.registrarEntrega(reservaId, lat, lng);
}