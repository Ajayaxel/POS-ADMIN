import '../entities/register_entity.dart';
import '../entities/register_form_data_entity.dart';
import '../entities/session_entity.dart';
import '../entities/cash_movement_entity.dart';
import '../entities/session_detail_entity.dart';

abstract class PosRepository {
  Future<List<RegisterEntity>> getRegisters(String uniqueId);
  Future<RegisterFormDataEntity> getRegisterFormData(String uniqueId);
  Future<void> createRegister(String uniqueId, Map<String, dynamic> data);
  Future<void> updateRegister(
    String uniqueId,
    int registerId,
    Map<String, dynamic> data,
  );
  Future<void> deleteRegister(String uniqueId, int registerId);

  Future<List<SessionEntity>> getSessions(String uniqueId);
  Future<void> createSession(String uniqueId, Map<String, dynamic> data);
  Future<void> closeSession(
    String uniqueId,
    int sessionId,
    Map<String, dynamic> data,
  );

  Future<List<CashMovementEntity>> getCashMovements(String uniqueId);
  Future<SessionDetailEntity> getSessionDetails(String uniqueId, int sessionId);
}
