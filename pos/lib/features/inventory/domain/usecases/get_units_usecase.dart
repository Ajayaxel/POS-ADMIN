import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/inventory/domain/entities/unit_entity.dart';
import 'package:pos/features/inventory/domain/repository/inventory_repository.dart';

class GetUnitsUseCase {
  final InventoryRepository repository;

  GetUnitsUseCase(this.repository);

  Future<Either<Failure, List<UnitEntity>>> execute(String uniqueId) async {
    return await repository.getUnits(uniqueId);
  }
}
