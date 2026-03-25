import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/inventory/domain/entities/unit_form_data_entity.dart';
import 'package:pos/features/inventory/domain/repository/inventory_repository.dart';

class GetUnitFormDataUseCase {
  final InventoryRepository repository;

  GetUnitFormDataUseCase({required this.repository});

  Future<Either<Failure, UnitFormDataEntity>> execute(String uniqueId) {
    return repository.getUnitFormData(uniqueId);
  }
}
