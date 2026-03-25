import '../entities/session_entity.dart';
import '../repository/pos_repository.dart';

class GetSessionsUseCase {
  final PosRepository repository;

  GetSessionsUseCase(this.repository);

  Future<List<SessionEntity>> call(String uniqueId) {
    return repository.getSessions(uniqueId);
  }
}
