import '../repository/pos_repository.dart';

class CloseSessionUseCase {
  final PosRepository repository;

  CloseSessionUseCase(this.repository);

  Future<void> call(String uniqueId, int sessionId, Map<String, dynamic> data) {
    return repository.closeSession(uniqueId, sessionId, data);
  }
}
