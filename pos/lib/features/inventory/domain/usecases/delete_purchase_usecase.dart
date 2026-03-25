import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/inventory/domain/repository/inventory_repository.dart';

class DeletePurchaseUseCase {
  final InventoryRepository repository;

  DeletePurchaseUseCase(this.repository);

  Future<Either<Failure, void>> execute(String uniqueId, int purchaseId) async {
    return await repository.deletePurchase(uniqueId, purchaseId);
  }
}
