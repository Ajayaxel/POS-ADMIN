import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/inventory/domain/entities/supplier_entity.dart';
import 'package:pos/features/inventory/domain/repository/inventory_repository.dart';

class UpdateSupplierUseCase {
  final InventoryRepository repository;

  UpdateSupplierUseCase({required this.repository});

  Future<Either<Failure, void>> execute(
    String uniqueId,
    SupplierEntity supplier,
  ) {
    return repository.updateSupplier(uniqueId, supplier);
  }
}
