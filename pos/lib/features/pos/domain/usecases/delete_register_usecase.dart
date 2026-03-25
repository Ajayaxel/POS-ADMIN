import '../repository/pos_repository.dart';

class DeleteRegisterUseCase {
  final PosRepository repository;

  DeleteRegisterUseCase(this.repository);

  Future<void> call(String uniqueId, int registerId) {
    return repository.deleteRegister(uniqueId, registerId);
  }
}
