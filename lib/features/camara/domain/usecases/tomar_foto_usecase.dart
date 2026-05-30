import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../repositories/camara_repository.dart';

class TomarFotoUseCase {
  final CamaraRepository repository;
  TomarFotoUseCase(this.repository);
  Future<Either<Failure, String>> call() =>
      repository.tomarFoto();
}