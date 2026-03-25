import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/inventory/domain/repository/inventory_repository.dart';

class DeleteIngredientUseCase {
  final InventoryRepository repository;

  DeleteIngredientUseCase(this.repository);

  Future<Either<Failure, void>> execute(
    String uniqueId,
    int ingredientId,
  ) async {
    return await repository.deleteIngredient(uniqueId, ingredientId);
  }
}
