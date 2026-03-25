import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/inventory/domain/entities/supplier_entity.dart';
import 'package:pos/features/inventory/domain/repository/inventory_repository.dart';

class AddSupplierUsecase {
  final InventoryRepository repository;

  AddSupplierUsecase({required this.repository});

  Future<Either<Failure, void>> call(
    String uniqueId,
    SupplierEntity supplier,
  ) async {
    return await repository.addSupplier(uniqueId, supplier);
  }
}
