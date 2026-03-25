import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/inventory/domain/entities/ingredient_entity.dart';
import 'package:pos/features/inventory/domain/repository/inventory_repository.dart';

class UpdateIngredientUseCase {
  final InventoryRepository repository;

  UpdateIngredientUseCase({required this.repository});

  Future<Either<Failure, void>> execute(
    String uniqueId,
    IngredientEntity ingredient,
  ) {
    return repository.updateIngredient(uniqueId, ingredient);
  }
}
