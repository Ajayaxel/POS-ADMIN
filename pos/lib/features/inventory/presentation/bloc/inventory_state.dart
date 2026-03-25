import 'package:equatable/equatable.dart';
import 'package:pos/features/inventory/domain/entities/unit_entity.dart';
import 'package:pos/features/inventory/domain/entities/supplier_entity.dart';
import 'package:pos/features/inventory/domain/entities/ingredient_entity.dart';
import 'package:pos/features/inventory/domain/entities/purchase_entity.dart';
import 'package:pos/features/inventory/domain/entities/unit_form_data_entity.dart';
import 'package:pos/features/inventory/domain/entities/supplier_form_data_entity.dart';
import 'package:pos/features/inventory/domain/entities/ingredient_form_data_entity.dart';
import 'package:pos/features/inventory/domain/entities/purchase_form_data_entity.dart';

abstract class InventoryState extends Equatable {
  const InventoryState();

  @override
  List<Object?> get props => [];
}

class InventoryInitial extends InventoryState {}

class InventoryLoading extends InventoryState {}

class UnitsLoaded extends InventoryState {
  final List<UnitEntity> units;

  const UnitsLoaded({required this.units});

  @override
  List<Object?> get props => [units];
}

class SuppliersLoaded extends InventoryState {
  final List<SupplierEntity> suppliers;

  const SuppliersLoaded({required this.suppliers});

  @override
  List<Object?> get props => [suppliers];
}

class IngredientsLoaded extends InventoryState {
  final List<IngredientEntity> ingredients;

  const IngredientsLoaded({required this.ingredients});

  @override
  List<Object?> get props => [ingredients];
}

class PurchasesLoaded extends InventoryState {
  final List<PurchaseEntity> purchases;

  const PurchasesLoaded({required this.purchases});

  @override
  List<Object?> get props => [purchases];
}

class InventoryActionSuccess extends InventoryState {
  final String message;

  const InventoryActionSuccess({required this.message});

  @override
  List<Object?> get props => [message];
}

class InventoryError extends InventoryState {
  final String message;

  const InventoryError({required this.message});

  @override
  List<Object?> get props => [message];
}

class UnitFormDataLoaded extends InventoryState {
  final UnitFormDataEntity unitFormData;

  const UnitFormDataLoaded({required this.unitFormData});

  @override
  List<Object?> get props => [unitFormData];
}

class SupplierFormDataLoaded extends InventoryState {
  final SupplierFormDataEntity supplierFormData;

  const SupplierFormDataLoaded({required this.supplierFormData});

  @override
  List<Object?> get props => [supplierFormData];
}

class IngredientFormDataLoaded extends InventoryState {
  final IngredientFormDataEntity ingredientFormData;

  const IngredientFormDataLoaded({required this.ingredientFormData});

  @override
  List<Object?> get props => [ingredientFormData];
}

class PurchaseFormDataLoaded extends InventoryState {
  final PurchaseFormDataEntity purchaseFormData;

  const PurchaseFormDataLoaded({required this.purchaseFormData});

  @override
  List<Object?> get props => [purchaseFormData];
}
