// ============================================================================
//  lib/features/camara/data/datasources/camara_datasource.dart
// ============================================================================
import 'package:image_picker/image_picker.dart';

abstract class CamaraDataSource {
  Future<XFile?> tomarFoto();
  Future<XFile?> elegirDeGaleria();
}

class CamaraDataSourceImpl implements CamaraDataSource {
  final ImagePicker _picker = ImagePicker();

  @override
  Future<XFile?> tomarFoto() =>
      _picker.pickImage(source: ImageSource.camera, imageQuality: 85);

  @override
  Future<XFile?> elegirDeGaleria() =>
      _picker.pickImage(source: ImageSource.gallery, imageQuality: 85);
}