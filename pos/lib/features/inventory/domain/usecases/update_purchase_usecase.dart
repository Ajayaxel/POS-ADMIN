import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/inventory/domain/entities/purchase_entity.dart';
import 'package:pos/features/inventory/domain/repository/inventory_repository.dart';

class UpdatePurchaseUseCase {
  final InventoryRepository repository;

  UpdatePurchaseUseCase({required this.repository});

  Future<Either<Failure, void>> execute(
    String uniqueId,
    PurchaseEntity purchase,
  ) {
    return repository.updatePurchase(uniqueId, purchase);
  }
}
