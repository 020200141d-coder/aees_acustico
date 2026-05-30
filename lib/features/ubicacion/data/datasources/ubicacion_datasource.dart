// ============================================================================
//  lib/features/ubicacion/data/datasources/ubicacion_datasource.dart
// ============================================================================
import 'package:geolocator/geolocator.dart';
import '../../../../core/database/daos/location_history_dao.dart';

abstract class UbicacionDataSource {
  Future<Position> getCurrentPosition();
  Stream<Position> watchPosition();
}

class UbicacionDataSourceImpl implements UbicacionDataSource {
  final LocationHistoryDao historyDao;
  UbicacionDataSourceImpl({required this.historyDao});

  @override
  Future<Position> getCurrentPosition() =>
      Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);

  @override
  Stream<Position> watchPosition() =>
      Geolocator.getPositionStream(
          locationSettings: const LocationSettings(
              accuracy: LocationAccuracy.high));
}