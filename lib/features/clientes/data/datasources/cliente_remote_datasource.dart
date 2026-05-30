// lib/features/clientes/data/datasources/cliente_remote_datasource.dart
import 'package:dio/dio.dart';
abstract class ClienteRemoteDataSource {}
class ClienteRemoteDataSourceImpl implements ClienteRemoteDataSource {
  final Dio client;
  ClienteRemoteDataSourceImpl({required this.client});
}
