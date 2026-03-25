import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/inventory/domain/entities/supplier_entity.dart';
import 'package:pos/features/inventory/domain/repository/inventory_repository.dart';

class GetSuppliersUseCase {
  final InventoryRepository repository;

  GetSuppliersUseCase(this.repository);

  Future<Either<Failure, List<SupplierEntity>>> execute(String uniqueId) async {
    return await repository.getSuppliers(uniqueId);
  }
}
