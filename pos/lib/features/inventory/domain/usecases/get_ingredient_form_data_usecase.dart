import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/inventory/domain/entities/ingredient_form_data_entity.dart';
import 'package:pos/features/inventory/domain/repository/inventory_repository.dart';

class GetIngredientFormDataUseCase {
  final InventoryRepository repository;

  GetIngredientFormDataUseCase({required this.repository});

  Future<Either<Failure, IngredientFormDataEntity>> execute(String uniqueId) {
    return repository.getIngredientFormData(uniqueId);
  }
}
