import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/inventory/domain/entities/purchase_entity.dart';
import 'package:pos/features/inventory/domain/repository/inventory_repository.dart';

class AddPurchaseUsecase {
  final InventoryRepository repository;

  AddPurchaseUsecase({required this.repository});

  Future<Either<Failure, void>> call(
    String uniqueId,
    PurchaseEntity purchase,
  ) async {
    return await repository.addPurchase(uniqueId, purchase);
  }
}
