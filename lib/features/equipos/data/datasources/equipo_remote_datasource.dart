import 'package:dio/dio.dart';
abstract class EquipoRemoteDataSource {}
class EquipoRemoteDataSourceImpl implements EquipoRemoteDataSource {
  final Dio client;
  EquipoRemoteDataSourceImpl({required this.client});
}