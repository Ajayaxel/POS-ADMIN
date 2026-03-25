import '../repository/pos_repository.dart';

class UpdateRegisterUseCase {
  final PosRepository repository;

  UpdateRegisterUseCase(this.repository);

  Future<void> call(
    String uniqueId,
    int registerId,
    Map<String, dynamic> data,
  ) {
    return repository.updateRegister(uniqueId, registerId, data);
  }
}
