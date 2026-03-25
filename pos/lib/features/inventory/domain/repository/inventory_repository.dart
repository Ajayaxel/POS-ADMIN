import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/inventory/domain/entities/unit_entity.dart';
import 'package:pos/features/inventory/domain/entities/supplier_entity.dart';
import 'package:pos/features/inventory/domain/entities/ingredient_entity.dart';
import 'package:pos/features/inventory/domain/entities/purchase_entity.dart';
import 'package:pos/features/inventory/domain/entities/unit_form_data_entity.dart';
import 'package:pos/features/inventory/domain/entities/supplier_form_data_entity.dart';
import 'package:pos/features/inventory/domain/entities/ingredient_form_data_entity.dart';
import 'package:pos/features/inventory/domain/entities/purchase_form_data_entity.dart';

abstract class InventoryRepository {
  Future<Either<Failure, List<UnitEntity>>> getUnits(String uniqueId);
  Future<Either<Failure, List<SupplierEntity>>> getSuppliers(String uniqueId);
  Future<Either<Failure, List<IngredientEntity>>> getIngredients(
    String uniqueId,
  );
  Future<Either<Failure, List<PurchaseEntity>>> getPurchases(String uniqueId);
  Future<Either<Failure, void>> deletePurchase(String uniqueId, int purchaseId);
  Future<Either<Failure, void>> deleteIngredient(
    String uniqueId,
    int ingredientId,
  );
  Future<Either<Failure, void>> deleteSupplier(String uniqueId, int supplierId);
  Future<Either<Failure, void>> deleteUnit(String uniqueId, int unitId);
  Future<Either<Failure, void>> addUnit(String uniqueId, UnitEntity unit);
  Future<Either<Failure, void>> addSupplier(
    String uniqueId,
    SupplierEntity supplier,
  );
  Future<Either<Failure, void>> addIngredient(
    String uniqueId,
    IngredientEntity ingredient,
  );
  Future<Either<Failure, void>> addPurchase(
    String uniqueId,
    PurchaseEntity purchase,
  );
  Future<Either<Failure, void>> updatePurchase(
    String uniqueId,
    PurchaseEntity purchase,
  );
  Future<Either<Failure, void>> updateIngredient(
    String uniqueId,
    IngredientEntity ingredient,
  );
  Future<Either<Failure, void>> updateUnit(String uniqueId, UnitEntity unit);
  Future<Either<Failure, void>> updateSupplier(
    String uniqueId,
    SupplierEntity supplier,
  );
  Future<Either<Failure, UnitFormDataEntity>> getUnitFormData(String uniqueId);
  Future<Either<Failure, SupplierFormDataEntity>> getSupplierFormData(
    String uniqueId,
  );
  Future<Either<Failure, IngredientFormDataEntity>> getIngredientFormData(
    String uniqueId,
  );
  Future<Either<Failure, PurchaseFormDataEntity>> getPurchaseFormData(
    String uniqueId,
  );
}
