import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/inventory/domain/repository/inventory_repository.dart';

class DeleteUnitUseCase {
  final InventoryRepository repository;

  DeleteUnitUseCase(this.repository);

  Future<Either<Failure, void>> execute(String uniqueId, int unitId) async {
    return await repository.deleteUnit(uniqueId, unitId);
  }
}
