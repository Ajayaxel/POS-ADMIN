import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/inventory/domain/entities/ingredient_entity.dart';
import 'package:pos/features/inventory/domain/repository/inventory_repository.dart';

class AddIngredientUsecase {
  final InventoryRepository repository;

  AddIngredientUsecase({required this.repository});

  Future<Either<Failure, void>> call(
    String uniqueId,
    IngredientEntity ingredient,
  ) async {
    return await repository.addIngredient(uniqueId, ingredient);
  }
}
