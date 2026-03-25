import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/inventory/domain/entities/purchase_form_data_entity.dart';
import 'package:pos/features/inventory/domain/repository/inventory_repository.dart';

class GetPurchaseFormDataUseCase {
  final InventoryRepository repository;

  GetPurchaseFormDataUseCase({required this.repository});

  Future<Either<Failure, PurchaseFormDataEntity>> execute(String uniqueId) {
    return repository.getPurchaseFormData(uniqueId);
  }
}
