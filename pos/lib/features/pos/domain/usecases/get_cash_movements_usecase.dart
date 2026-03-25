import '../entities/cash_movement_entity.dart';
import '../repository/pos_repository.dart';

class GetCashMovementsUseCase {
  final PosRepository repository;

  GetCashMovementsUseCase(this.repository);

  Future<List<CashMovementEntity>> call(String uniqueId) {
    return repository.getCashMovements(uniqueId);
  }
}
