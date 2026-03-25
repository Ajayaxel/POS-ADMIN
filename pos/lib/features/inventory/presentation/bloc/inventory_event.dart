import 'package:equatable/equatable.dart';
import 'package:pos/features/inventory/domain/entities/unit_entity.dart';
import 'package:pos/features/inventory/domain/entities/supplier_entity.dart';
import 'package:pos/features/inventory/domain/entities/ingredient_entity.dart';
import 'package:pos/features/inventory/domain/entities/purchase_entity.dart';

abstract class InventoryEvent extends Equatable {
  const InventoryEvent();

  @override
  List<Object?> get props => [];
}

class GetUnitsRequested extends InventoryEvent {
  final String uniqueId;

  const GetUnitsRequested({required this.uniqueId});

  @override
  List<Object?> get props => [uniqueId];
}

class GetSuppliersRequested extends InventoryEvent {
  final String uniqueId;

  const GetSuppliersRequested({required this.uniqueId});

  @override
  List<Object?> get props => [uniqueId];
}

class GetIngredientsRequested extends InventoryEvent {
  final String uniqueId;

  const GetIngredientsRequested({required this.uniqueId});

  @override
  List<Object?> get props => [uniqueId];
}

class GetPurchasesRequested extends InventoryEvent {
  final String uniqueId;

  const GetPurchasesRequested({required this.uniqueId});

  @override
  List<Object?> get props => [uniqueId];
}

class DeletePurchaseRequested extends InventoryEvent {
  final String uniqueId;
  final int purchaseId;

  const DeletePurchaseRequested({
    required this.uniqueId,
    required this.purchaseId,
  });

  @override
  List<Object?> get props => [uniqueId, purchaseId];
}

class DeleteIngredientRequested extends InventoryEvent {
  final String uniqueId;
  final int ingredientId;

  const DeleteIngredientRequested({
    required this.uniqueId,
    required this.ingredientId,
  });

  @override
  List<Object?> get props => [uniqueId, ingredientId];
}

class DeleteSupplierRequested extends InventoryEvent {
  final String uniqueId;
  final int supplierId;

  const DeleteSupplierRequested({
    required this.uniqueId,
    required this.supplierId,
  });

  @override
  List<Object?> get props => [uniqueId, supplierId];
}

class DeleteUnitRequested extends InventoryEvent {
  final String uniqueId;
  final int unitId;

  const DeleteUnitRequested({required this.uniqueId, required this.unitId});

  @override
  List<Object?> get props => [uniqueId, unitId];
}

class AddUnitRequested extends InventoryEvent {
  final String uniqueId;
  final UnitEntity unit;

  const AddUnitRequested({required this.uniqueId, required this.unit});

  @override
  List<Object?> get props => [uniqueId, unit];
}

class AddSupplierRequested extends InventoryEvent {
  final String uniqueId;
  final SupplierEntity supplier;

  const AddSupplierRequested({required this.uniqueId, required this.supplier});

  @override
  List<Object?> get props => [uniqueId, supplier];
}

class AddIngredientRequested extends InventoryEvent {
  final String uniqueId;
  final IngredientEntity ingredient;

  const AddIngredientRequested({
    required this.uniqueId,
    required this.ingredient,
  });

  @override
  List<Object?> get props => [uniqueId, ingredient];
}

class AddPurchaseRequested extends InventoryEvent {
  final String uniqueId;
  final PurchaseEntity purchase;

  const AddPurchaseRequested({required this.uniqueId, required this.purchase});

  @override
  List<Object?> get props => [uniqueId, purchase];
}

class GetUnitFormDataRequested extends InventoryEvent {
  final String uniqueId;

  const GetUnitFormDataRequested({required this.uniqueId});

  @override
  List<Object?> get props => [uniqueId];
}

class GetSupplierFormDataRequested extends InventoryEvent {
  final String uniqueId;

  const GetSupplierFormDataRequested({required this.uniqueId});

  @override
  List<Object?> get props => [uniqueId];
}

class GetIngredientFormDataRequested extends InventoryEvent {
  final String uniqueId;

  const GetIngredientFormDataRequested({required this.uniqueId});

  @override
  List<Object?> get props => [uniqueId];
}

class GetPurchaseFormDataRequested extends InventoryEvent {
  final String uniqueId;

  const GetPurchaseFormDataRequested({required this.uniqueId});

  @override
  List<Object?> get props => [uniqueId];
}

class UpdatePurchaseRequested extends InventoryEvent {
  final String uniqueId;
  final PurchaseEntity purchase;

  const UpdatePurchaseRequested({
    required this.uniqueId,
    required this.purchase,
  });

  @override
  List<Object?> get props => [uniqueId, purchase];
}

class UpdateIngredientRequested extends InventoryEvent {
  final String uniqueId;
  final IngredientEntity ingredient;

  const UpdateIngredientRequested({
    required this.uniqueId,
    required this.ingredient,
  });

  @override
  List<Object?> get props => [uniqueId, ingredient];
}

class UpdateUnitRequested extends InventoryEvent {
  final String uniqueId;
  final UnitEntity unit;

  const UpdateUnitRequested({required this.uniqueId, required this.unit});

  @override
  List<Object?> get props => [uniqueId, unit];
}

class UpdateSupplierRequested extends InventoryEvent {
  final String uniqueId;
  final SupplierEntity supplier;

  const UpdateSupplierRequested({
    required this.uniqueId,
    required this.supplier,
  });

  @override
  List<Object?> get props => [uniqueId, supplier];
}
