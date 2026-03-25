import '../repository/pos_repository.dart';

class CreateSessionUseCase {
  final PosRepository repository;

  CreateSessionUseCase(this.repository);

  Future<void> call(String uniqueId, Map<String, dynamic> data) {
    return repository.createSession(uniqueId, data);
  }
}
