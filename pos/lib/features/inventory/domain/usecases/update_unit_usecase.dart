import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/inventory/domain/entities/unit_entity.dart';
import 'package:pos/features/inventory/domain/repository/inventory_repository.dart';

class UpdateUnitUseCase {
  final InventoryRepository repository;

  UpdateUnitUseCase({required this.repository});

  Future<Either<Failure, void>> execute(String uniqueId, UnitEntity unit) {
    return repository.updateUnit(uniqueId, unit);
  }
}
