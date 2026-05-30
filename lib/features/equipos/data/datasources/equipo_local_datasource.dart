abstract class EquipoLocalDataSource {}
class EquipoLocalDataSourceImpl implements EquipoLocalDataSource {
  final dynamic dao;
  EquipoLocalDataSourceImpl(this.dao);
}