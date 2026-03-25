import '../repository/pos_repository.dart';

class CreateRegisterUseCase {
  final PosRepository repository;

  CreateRegisterUseCase(this.repository);

  Future<void> call(String uniqueId, Map<String, dynamic> data) {
    return repository.createRegister(uniqueId, data);
  }
}
