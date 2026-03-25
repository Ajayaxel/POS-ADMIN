import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/inventory/domain/entities/supplier_form_data_entity.dart';
import 'package:pos/features/inventory/domain/repository/inventory_repository.dart';

class GetSupplierFormDataUseCase {
  final InventoryRepository repository;

  GetSupplierFormDataUseCase({required this.repository});

  Future<Either<Failure, SupplierFormDataEntity>> execute(String uniqueId) {
    return repository.getSupplierFormData(uniqueId);
  }
}
