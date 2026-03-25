import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/inventory/domain/entities/ingredient_entity.dart';
import 'package:pos/features/inventory/domain/repository/inventory_repository.dart';

class GetIngredientsUseCase {
  final InventoryRepository repository;

  GetIngredientsUseCase(this.repository);

  Future<Either<Failure, List<IngredientEntity>>> execute(
    String uniqueId,
  ) async {
    return await repository.getIngredients(uniqueId);
  }
}
