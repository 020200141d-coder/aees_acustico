// lib/features/combos/data/datasources/combo_remote_datasource.dart
import 'package:dio/dio.dart';

abstract class ComboRemoteDataSource {
  Future<List<Map<String, dynamic>>> getCombos();
}

class ComboRemoteDataSourceImpl implements ComboRemoteDataSource {
  final Dio client;
  ComboRemoteDataSourceImpl({required this.client});

  @override
  Future<List<Map<String, dynamic>>> getCombos() async => [];
}