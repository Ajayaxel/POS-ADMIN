import '../entities/session_detail_entity.dart';
import '../repository/pos_repository.dart';

class GetSessionDetailsUseCase {
  final PosRepository repository;

  GetSessionDetailsUseCase(this.repository);

  Future<SessionDetailEntity> call(String uniqueId, int sessionId) {
    return repository.getSessionDetails(uniqueId, sessionId);
  }
}
