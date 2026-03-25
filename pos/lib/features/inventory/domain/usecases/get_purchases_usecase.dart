import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/inventory/domain/entities/purchase_entity.dart';
import 'package:pos/features/inventory/domain/repository/inventory_repository.dart';

class GetPurchasesUseCase {
  final InventoryRepository repository;

  GetPurchasesUseCase(this.repository);

  Future<Either<Failure, List<PurchaseEntity>>> execute(String uniqueId) async {
    return await repository.getPurchases(uniqueId);
  }
}
