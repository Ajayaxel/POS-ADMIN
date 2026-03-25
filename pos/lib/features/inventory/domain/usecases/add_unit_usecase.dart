import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/inventory/domain/entities/unit_entity.dart';
import 'package:pos/features/inventory/domain/repository/inventory_repository.dart';

class AddUnitUsecase {
  final InventoryRepository repository;

  AddUnitUsecase({required this.repository});

  Future<Either<Failure, void>> call(String uniqueId, UnitEntity unit) async {
    return await repository.addUnit(uniqueId, unit);
  }
}
