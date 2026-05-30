// lib/features/reservas/data/datasources/reserva_remote_datasource.dart
import 'package:dio/dio.dart';

abstract class ReservaRemoteDataSource {}

class ReservaRemoteDataSourceImpl implements ReservaRemoteDataSource {
  final Dio client;
  ReservaRemoteDataSourceImpl({required this.client});
}
