import '../../domain/entities/register_entity.dart';
import '../../domain/entities/register_form_data_entity.dart';
import '../../domain/entities/session_entity.dart';
import '../../domain/entities/cash_movement_entity.dart';
import '../../domain/entities/session_detail_entity.dart';
import '../../domain/repository/pos_repository.dart';
import '../datasource/pos_remote_datasource.dart';

class PosRepositoryImpl implements PosRepository {
  final PosRemoteDataSource remoteDataSource;

  PosRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<RegisterEntity>> getRegisters(String uniqueId) {
    return remoteDataSource.getRegisters(uniqueId);
  }

  @override
  Future<RegisterFormDataEntity> getRegisterFormData(String uniqueId) {
    return remoteDataSource.getRegisterFormData(uniqueId);
  }

  @override
  Future<void> createRegister(String uniqueId, Map<String, dynamic> data) {
    return remoteDataSource.createRegister(uniqueId, data);
  }

  @override
  Future<void> updateRegister(
    String uniqueId,
    int registerId,
    Map<String, dynamic> data,
  ) {
    return remoteDataSource.updateRegister(uniqueId, registerId, data);
  }

  @override
  Future<void> deleteRegister(String uniqueId, int registerId) {
    return remoteDataSource.deleteRegister(uniqueId, registerId);
  }

  @override
  Future<List<SessionEntity>> getSessions(String uniqueId) {
    return remoteDataSource.getSessions(uniqueId);
  }

  @override
  Future<void> createSession(String uniqueId, Map<String, dynamic> data) {
    return remoteDataSource.createSession(uniqueId, data);
  }

  @override
  Future<void> closeSession(
    String uniqueId,
    int sessionId,
    Map<String, dynamic> data,
  ) {
    return remoteDataSource.closeSession(uniqueId, sessionId, data);
  }

  @override
  Future<List<CashMovementEntity>> getCashMovements(String uniqueId) {
    return remoteDataSource.getCashMovements(uniqueId);
  }

  @override
  Future<SessionDetailEntity> getSessionDetails(
    String uniqueId,
    int sessionId,
  ) {
    return remoteDataSource.getSessionDetails(uniqueId, sessionId);
  }
}
