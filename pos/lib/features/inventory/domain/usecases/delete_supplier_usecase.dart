import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/inventory/domain/repository/inventory_repository.dart';

class DeleteSupplierUseCase {
  final InventoryRepository repository;

  DeleteSupplierUseCase(this.repository);

  Future<Either<Failure, void>> execute(String uniqueId, int supplierId) async {
    return await repository.deleteSupplier(uniqueId, supplierId);
  }
}
