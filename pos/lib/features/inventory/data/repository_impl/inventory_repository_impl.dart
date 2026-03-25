import 'package:dartz/dartz.dart';
import 'package:pos/core/error/exceptions.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/inventory/data/datasource/inventory_remote_datasource.dart';
import 'package:pos/features/inventory/domain/entities/unit_entity.dart';
import 'package:pos/features/inventory/domain/entities/supplier_entity.dart';
import 'package:pos/features/inventory/domain/entities/ingredient_entity.dart';
import 'package:pos/features/inventory/domain/entities/purchase_entity.dart';
import 'package:pos/features/inventory/domain/entities/unit_form_data_entity.dart';
import 'package:pos/features/inventory/domain/entities/supplier_form_data_entity.dart';
import 'package:pos/features/inventory/domain/entities/ingredient_form_data_entity.dart';
import 'package:pos/features/inventory/domain/entities/purchase_form_data_entity.dart';
import 'package:pos/features/inventory/domain/repository/inventory_repository.dart';
import 'package:pos/features/inventory/data/models/unit_model.dart';
import 'package:pos/features/inventory/data/models/supplier_model.dart';
import 'package:pos/features/inventory/data/models/ingredient_model.dart';
import 'package:pos/features/inventory/data/models/purchase_model.dart';
import 'package:pos/features/inventory/data/models/purchase_item_model.dart';

class InventoryRepositoryImpl implements InventoryRepository {
  final InventoryRemoteDataSource remoteDataSource;

  InventoryRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, void>> addUnit(
    String uniqueId,
    UnitEntity unit,
  ) async {
    try {
      final unitModel = UnitModel(
        id: unit.id,
        name: unit.name,
        shortName: unit.shortName,
        precision: unit.precision,
        symbol: unit.symbol,
        type: unit.type,
        isActive: unit.isActive,
      );
      await remoteDataSource.addUnit(uniqueId, unitModel);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> addSupplier(
    String uniqueId,
    SupplierEntity supplier,
  ) async {
    try {
      final supplierModel = SupplierModel(
        id: supplier.id,
        name: supplier.name,
        email: supplier.email,
        phone: supplier.phone,
        address: supplier.address,
        branchId: supplier.branchId,
      );
      await remoteDataSource.addSupplier(uniqueId, supplierModel);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> addIngredient(
    String uniqueId,
    IngredientEntity ingredient,
  ) async {
    try {
      final ingredientModel = IngredientModel(
        id: ingredient.id,
        name: ingredient.name,
        branchId: ingredient.branchId,
        unitId: ingredient.unitId,
        currencyId: ingredient.currencyId,
        costPerUnit: ingredient.costPerUnit,
        quantity: ingredient.quantity,
        returnable: ingredient.returnable,
        createdAt: ingredient.createdAt,
        updatedAt: ingredient.updatedAt,
        stock: ingredient.stock,
        purchasePrice: ingredient.purchasePrice,
        alertQuantity: ingredient.alertQuantity,
        isActive: ingredient.isActive,
      );
      await remoteDataSource.addIngredient(uniqueId, ingredientModel);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> addPurchase(
    String uniqueId,
    PurchaseEntity purchase,
  ) async {
    try {
      final purchaseModel = PurchaseModel(
        id: purchase.id,
        branchId: purchase.branchId,
        supplierId: purchase.supplierId,
        currencyId: purchase.currencyId,
        tax: purchase.tax,
        discount: purchase.discount,
        expectedDate: purchase.expectedDate,
        notes: purchase.notes,
        status: purchase.status,
        referenceNo: purchase.referenceNo,
        total: purchase.total,
        createdAt: purchase.createdAt,
        updatedAt: purchase.updatedAt,
        date: purchase.date,
        kitchenId: purchase.kitchenId,
        taxAmount: purchase.taxAmount,
        discountAmount: purchase.discountAmount,
        shippingCharges: purchase.shippingCharges,
        otherCharges: purchase.otherCharges,
        items: purchase.items
            ?.map(
              (e) => PurchaseItemModel(
                ingredientId: e.ingredientId,
                quantity: e.quantity,
                unitCost: e.unitCost,
                taxAmount: e.taxAmount,
                discountAmount: e.discountAmount,
              ),
            )
            .toList(),
      );
      await remoteDataSource.addPurchase(uniqueId, purchaseModel);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<SupplierEntity>>> getSuppliers(
    String uniqueId,
  ) async {
    try {
      final suppliers = await remoteDataSource.getSuppliers(uniqueId);
      return Right(suppliers);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<UnitEntity>>> getUnits(String uniqueId) async {
    try {
      final units = await remoteDataSource.getUnits(uniqueId);
      return Right(units);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<IngredientEntity>>> getIngredients(
    String uniqueId,
  ) async {
    try {
      final ingredients = await remoteDataSource.getIngredients(uniqueId);
      return Right(ingredients);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<PurchaseEntity>>> getPurchases(
    String uniqueId,
  ) async {
    try {
      final purchases = await remoteDataSource.getPurchases(uniqueId);
      return Right(purchases);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deletePurchase(
    String uniqueId,
    int purchaseId,
  ) async {
    try {
      await remoteDataSource.deletePurchase(uniqueId, purchaseId);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteIngredient(
    String uniqueId,
    int ingredientId,
  ) async {
    try {
      await remoteDataSource.deleteIngredient(uniqueId, ingredientId);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteSupplier(
    String uniqueId,
    int supplierId,
  ) async {
    try {
      await remoteDataSource.deleteSupplier(uniqueId, supplierId);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteUnit(String uniqueId, int unitId) async {
    try {
      await remoteDataSource.deleteUnit(uniqueId, unitId);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateIngredient(
    String uniqueId,
    IngredientEntity ingredient,
  ) async {
    try {
      final ingredientModel = IngredientModel(
        id: ingredient.id,
        name: ingredient.name,
        branchId: ingredient.branchId,
        unitId: ingredient.unitId,
        currencyId: ingredient.currencyId,
        costPerUnit: ingredient.costPerUnit,
        quantity: ingredient.quantity,
        returnable: ingredient.returnable,
        createdAt: ingredient.createdAt,
        updatedAt: ingredient.updatedAt,
        stock: ingredient.stock,
        purchasePrice: ingredient.purchasePrice,
        alertQuantity: ingredient.alertQuantity,
        isActive: ingredient.isActive,
      );
      await remoteDataSource.updateIngredient(uniqueId, ingredientModel);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateUnit(
    String uniqueId,
    UnitEntity unit,
  ) async {
    try {
      final unitModel = UnitModel(
        id: unit.id,
        name: unit.name,
        shortName: unit.shortName,
        precision: unit.precision,
        symbol: unit.symbol,
        type: unit.type,
        isActive: unit.isActive,
      );
      await remoteDataSource.updateUnit(uniqueId, unitModel);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateSupplier(
    String uniqueId,
    SupplierEntity supplier,
  ) async {
    try {
      final supplierModel = SupplierModel(
        id: supplier.id,
        name: supplier.name,
        branchId: supplier.branchId,
        email: supplier.email,
        phone: supplier.phone,
        address: supplier.address,
      );
      await remoteDataSource.updateSupplier(uniqueId, supplierModel);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updatePurchase(
    String uniqueId,
    PurchaseEntity purchase,
  ) async {
    try {
      final purchaseModel = PurchaseModel(
        id: purchase.id,
        branchId: purchase.branchId,
        supplierId: purchase.supplierId,
        currencyId: purchase.currencyId,
        tax: purchase.tax,
        discount: purchase.discount,
        expectedDate: purchase.expectedDate,
        notes: purchase.notes,
        status: purchase.status,
        referenceNo: purchase.referenceNo,
        total: purchase.total,
        createdAt: purchase.createdAt,
        updatedAt: purchase.updatedAt,
        date: purchase.date,
        kitchenId: purchase.kitchenId,
        taxAmount: purchase.taxAmount,
        discountAmount: purchase.discountAmount,
        shippingCharges: purchase.shippingCharges,
        otherCharges: purchase.otherCharges,
        items: purchase.items
            ?.map(
              (e) => PurchaseItemModel(
                ingredientId: e.ingredientId,
                quantity: e.quantity,
                unitCost: e.unitCost,
                taxAmount: e.taxAmount,
                discountAmount: e.discountAmount,
              ),
            )
            .toList(),
      );
      await remoteDataSource.updatePurchase(uniqueId, purchaseModel);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, UnitFormDataEntity>> getUnitFormData(
    String uniqueId,
  ) async {
    try {
      final unitFormData = await remoteDataSource.getUnitFormData(uniqueId);
      return Right(unitFormData);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, SupplierFormDataEntity>> getSupplierFormData(
    String uniqueId,
  ) async {
    try {
      final supplierFormData = await remoteDataSource.getSupplierFormData(
        uniqueId,
      );
      return Right(supplierFormData);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, IngredientFormDataEntity>> getIngredientFormData(
    String uniqueId,
  ) async {
    try {
      final ingredientFormData = await remoteDataSource.getIngredientFormData(
        uniqueId,
      );
      return Right(ingredientFormData);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, PurchaseFormDataEntity>> getPurchaseFormData(
    String uniqueId,
  ) async {
    try {
      final purchaseFormData = await remoteDataSource.getPurchaseFormData(
        uniqueId,
      );
      return Right(purchaseFormData);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
