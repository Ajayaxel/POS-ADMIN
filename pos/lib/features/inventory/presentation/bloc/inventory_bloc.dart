import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pos/features/inventory/domain/entities/unit_entity.dart';
import 'package:pos/features/inventory/domain/entities/supplier_entity.dart';
import 'package:pos/features/inventory/domain/entities/ingredient_entity.dart';
import 'package:pos/features/inventory/domain/entities/purchase_entity.dart';
import 'package:pos/features/inventory/domain/entities/unit_form_data_entity.dart';
import 'package:pos/features/inventory/domain/entities/supplier_form_data_entity.dart';
import 'package:pos/features/inventory/domain/entities/ingredient_form_data_entity.dart';
import 'package:pos/features/inventory/domain/entities/purchase_form_data_entity.dart';
import 'package:pos/features/inventory/domain/usecases/get_units_usecase.dart';
import 'package:pos/features/inventory/domain/usecases/get_suppliers_usecase.dart';
import 'package:pos/features/inventory/domain/usecases/get_ingredients_usecase.dart';
import 'package:pos/features/inventory/domain/usecases/get_purchases_usecase.dart';
import 'package:pos/features/inventory/domain/usecases/delete_purchase_usecase.dart';
import 'package:pos/features/inventory/domain/usecases/delete_ingredient_usecase.dart';
import 'package:pos/features/inventory/domain/usecases/delete_supplier_usecase.dart';
import 'package:pos/features/inventory/domain/usecases/delete_unit_usecase.dart';
import 'package:pos/features/inventory/domain/usecases/add_unit_usecase.dart';
import 'package:pos/features/inventory/domain/usecases/add_supplier_usecase.dart';
import 'package:pos/features/inventory/domain/usecases/add_ingredient_usecase.dart';
import 'package:pos/features/inventory/domain/usecases/add_purchase_usecase.dart';
import 'package:pos/features/inventory/domain/usecases/get_unit_form_data_usecase.dart';
import 'package:pos/features/inventory/domain/usecases/get_supplier_form_data_usecase.dart';
import 'package:pos/features/inventory/domain/usecases/get_ingredient_form_data_usecase.dart';
import 'package:pos/features/inventory/domain/usecases/get_purchase_form_data_usecase.dart';
import 'package:pos/features/inventory/domain/usecases/update_purchase_usecase.dart';
import 'package:pos/features/inventory/domain/usecases/update_ingredient_usecase.dart';
import 'package:pos/features/inventory/domain/usecases/update_supplier_usecase.dart';
import 'package:pos/features/inventory/domain/usecases/update_unit_usecase.dart';
import 'package:pos/features/inventory/presentation/bloc/inventory_event.dart';
import 'package:pos/features/inventory/presentation/bloc/inventory_state.dart';

class InventoryBloc extends Bloc<InventoryEvent, InventoryState> {
  final GetUnitsUseCase getUnitsUseCase;
  final GetSuppliersUseCase getSuppliersUseCase;
  final GetIngredientsUseCase getIngredientsUseCase;
  final GetPurchasesUseCase getPurchasesUseCase;
  final DeletePurchaseUseCase deletePurchaseUseCase;
  final DeleteIngredientUseCase deleteIngredientUseCase;
  final DeleteSupplierUseCase deleteSupplierUseCase;
  final DeleteUnitUseCase deleteUnitUseCase;
  final AddUnitUsecase addUnitUsecase;
  final AddSupplierUsecase addSupplierUsecase;
  final AddIngredientUsecase addIngredientUsecase;
  final AddPurchaseUsecase addPurchaseUsecase;
  final GetUnitFormDataUseCase getUnitFormDataUseCase;
  final GetSupplierFormDataUseCase getSupplierFormDataUseCase;
  final GetIngredientFormDataUseCase getIngredientFormDataUseCase;
  final GetPurchaseFormDataUseCase getPurchaseFormDataUseCase;
  final UpdatePurchaseUseCase updatePurchaseUseCase;
  final UpdateIngredientUseCase updateIngredientUseCase;
  final UpdateSupplierUseCase updateSupplierUseCase;
  final UpdateUnitUseCase updateUnitUseCase;

  // Caches
  List<UnitEntity> _units = [];
  List<SupplierEntity> _suppliers = [];
  List<IngredientEntity> _ingredients = [];
  List<PurchaseEntity> _purchases = [];
  UnitFormDataEntity? _unitFormData;
  SupplierFormDataEntity? _supplierFormData;
  IngredientFormDataEntity? _ingredientFormData;
  PurchaseFormDataEntity? _purchaseFormData;

  List<UnitEntity> get units => _units;
  List<SupplierEntity> get suppliers => _suppliers;
  List<IngredientEntity> get ingredients => _ingredients;
  List<PurchaseEntity> get purchases => _purchases;
  UnitFormDataEntity? get unitFormData => _unitFormData;
  SupplierFormDataEntity? get supplierFormData => _supplierFormData;
  IngredientFormDataEntity? get ingredientFormData => _ingredientFormData;
  PurchaseFormDataEntity? get purchaseFormData => _purchaseFormData;

  InventoryBloc({
    required this.getUnitsUseCase,
    required this.getSuppliersUseCase,
    required this.getIngredientsUseCase,
    required this.getPurchasesUseCase,
    required this.deletePurchaseUseCase,
    required this.deleteIngredientUseCase,
    required this.deleteSupplierUseCase,
    required this.deleteUnitUseCase,
    required this.addUnitUsecase,
    required this.addSupplierUsecase,
    required this.addIngredientUsecase,
    required this.addPurchaseUsecase,
    required this.getUnitFormDataUseCase,
    required this.getSupplierFormDataUseCase,
    required this.getIngredientFormDataUseCase,
    required this.getPurchaseFormDataUseCase,
    required this.updatePurchaseUseCase,
    required this.updateIngredientUseCase,
    required this.updateSupplierUseCase,
    required this.updateUnitUseCase,
  }) : super(InventoryInitial()) {
    on<GetUnitsRequested>(_onGetUnitsRequested);
    on<GetSuppliersRequested>(_onGetSuppliersRequested);
    on<GetIngredientsRequested>(_onGetIngredientsRequested);
    on<GetPurchasesRequested>(_onGetPurchasesRequested);
    on<DeletePurchaseRequested>(_onDeletePurchaseRequested);
    on<DeleteIngredientRequested>(_onDeleteIngredientRequested);
    on<DeleteSupplierRequested>(_onDeleteSupplierRequested);
    on<DeleteUnitRequested>(_onDeleteUnitRequested);
    on<AddUnitRequested>(_onAddUnitRequested);
    on<AddSupplierRequested>(_onAddSupplierRequested);
    on<AddIngredientRequested>(_onAddIngredientRequested);
    on<AddPurchaseRequested>(_onAddPurchaseRequested);
    on<GetUnitFormDataRequested>(_onGetUnitFormDataRequested);
    on<GetSupplierFormDataRequested>(_onGetSupplierFormDataRequested);
    on<GetIngredientFormDataRequested>(_onGetIngredientFormDataRequested);
    on<GetPurchaseFormDataRequested>(_onGetPurchaseFormDataRequested);
    on<UpdatePurchaseRequested>(_onUpdatePurchaseRequested);
    on<UpdateIngredientRequested>(_onUpdateIngredientRequested);
    on<UpdateSupplierRequested>(_onUpdateSupplierRequested);
    on<UpdateUnitRequested>(_onUpdateUnitRequested);
  }

  Future<void> _onGetUnitsRequested(
    GetUnitsRequested event,
    Emitter<InventoryState> emit,
  ) async {
    emit(InventoryLoading());
    final result = await getUnitsUseCase.execute(event.uniqueId);

    result.fold((failure) => emit(InventoryError(message: failure.message)), (
      units,
    ) {
      _units = units;
      emit(UnitsLoaded(units: units));
    });
  }

  Future<void> _onGetSuppliersRequested(
    GetSuppliersRequested event,
    Emitter<InventoryState> emit,
  ) async {
    emit(InventoryLoading());
    final result = await getSuppliersUseCase.execute(event.uniqueId);

    result.fold((failure) => emit(InventoryError(message: failure.message)), (
      suppliers,
    ) {
      _suppliers = suppliers;
      emit(SuppliersLoaded(suppliers: suppliers));
    });
  }

  Future<void> _onGetIngredientsRequested(
    GetIngredientsRequested event,
    Emitter<InventoryState> emit,
  ) async {
    emit(InventoryLoading());
    final result = await getIngredientsUseCase.execute(event.uniqueId);

    result.fold((failure) => emit(InventoryError(message: failure.message)), (
      ingredients,
    ) {
      _ingredients = ingredients;
      emit(IngredientsLoaded(ingredients: ingredients));
    });
  }

  Future<void> _onGetPurchasesRequested(
    GetPurchasesRequested event,
    Emitter<InventoryState> emit,
  ) async {
    emit(InventoryLoading());
    final result = await getPurchasesUseCase.execute(event.uniqueId);

    result.fold((failure) => emit(InventoryError(message: failure.message)), (
      purchases,
    ) {
      _purchases = purchases;
      emit(PurchasesLoaded(purchases: purchases));
    });
  }

  Future<void> _onDeletePurchaseRequested(
    DeletePurchaseRequested event,
    Emitter<InventoryState> emit,
  ) async {
    final currentState = state;
    final result = await deletePurchaseUseCase.execute(
      event.uniqueId,
      event.purchaseId,
    );

    result.fold((failure) => emit(InventoryError(message: failure.message)), (
      _,
    ) {
      if (currentState is PurchasesLoaded) {
        final updatedPurchases = currentState.purchases
            .where((item) => item.id != event.purchaseId)
            .toList();
        emit(PurchasesLoaded(purchases: updatedPurchases));
      }
      emit(
        const InventoryActionSuccess(message: 'Purchase deleted successfully.'),
      );
    });
  }

  Future<void> _onDeleteIngredientRequested(
    DeleteIngredientRequested event,
    Emitter<InventoryState> emit,
  ) async {
    final currentState = state;
    final result = await deleteIngredientUseCase.execute(
      event.uniqueId,
      event.ingredientId,
    );

    result.fold((failure) => emit(InventoryError(message: failure.message)), (
      _,
    ) {
      if (currentState is IngredientsLoaded) {
        final updatedIngredients = currentState.ingredients
            .where((item) => item.id != event.ingredientId)
            .toList();
        emit(IngredientsLoaded(ingredients: updatedIngredients));
      }
      emit(
        const InventoryActionSuccess(
          message: 'Ingredient deleted successfully.',
        ),
      );
    });
  }

  Future<void> _onDeleteSupplierRequested(
    DeleteSupplierRequested event,
    Emitter<InventoryState> emit,
  ) async {
    final currentState = state;
    final result = await deleteSupplierUseCase.execute(
      event.uniqueId,
      event.supplierId,
    );

    result.fold((failure) => emit(InventoryError(message: failure.message)), (
      _,
    ) {
      if (currentState is SuppliersLoaded) {
        final updatedSuppliers = currentState.suppliers
            .where((item) => item.id != event.supplierId)
            .toList();
        emit(SuppliersLoaded(suppliers: updatedSuppliers));
      }
      emit(
        const InventoryActionSuccess(message: 'Supplier deleted successfully.'),
      );
    });
  }

  Future<void> _onDeleteUnitRequested(
    DeleteUnitRequested event,
    Emitter<InventoryState> emit,
  ) async {
    final currentState = state;
    final result = await deleteUnitUseCase.execute(
      event.uniqueId,
      event.unitId,
    );

    result.fold((failure) => emit(InventoryError(message: failure.message)), (
      _,
    ) {
      if (currentState is UnitsLoaded) {
        final updatedUnits = currentState.units
            .where((item) => item.id != event.unitId)
            .toList();
        emit(UnitsLoaded(units: updatedUnits));
      }
      emit(const InventoryActionSuccess(message: 'Unit deleted successfully.'));
    });
  }

  Future<void> _onAddUnitRequested(
    AddUnitRequested event,
    Emitter<InventoryState> emit,
  ) async {
    emit(InventoryLoading());
    final result = await addUnitUsecase.call(event.uniqueId, event.unit);

    result.fold((failure) => emit(InventoryError(message: failure.message)), (
      _,
    ) {
      emit(const InventoryActionSuccess(message: 'Unit created successfully.'));
      add(GetUnitsRequested(uniqueId: event.uniqueId));
    });
  }

  Future<void> _onAddSupplierRequested(
    AddSupplierRequested event,
    Emitter<InventoryState> emit,
  ) async {
    emit(InventoryLoading());
    final result = await addSupplierUsecase.call(
      event.uniqueId,
      event.supplier,
    );

    result.fold((failure) => emit(InventoryError(message: failure.message)), (
      _,
    ) {
      emit(
        const InventoryActionSuccess(message: 'Supplier created successfully.'),
      );
      add(GetSuppliersRequested(uniqueId: event.uniqueId));
    });
  }

  Future<void> _onAddIngredientRequested(
    AddIngredientRequested event,
    Emitter<InventoryState> emit,
  ) async {
    emit(InventoryLoading());
    final result = await addIngredientUsecase.call(
      event.uniqueId,
      event.ingredient,
    );

    result.fold((failure) => emit(InventoryError(message: failure.message)), (
      _,
    ) {
      emit(
        const InventoryActionSuccess(
          message: 'Ingredient created successfully.',
        ),
      );
      add(GetIngredientsRequested(uniqueId: event.uniqueId));
    });
  }

  Future<void> _onAddPurchaseRequested(
    AddPurchaseRequested event,
    Emitter<InventoryState> emit,
  ) async {
    emit(InventoryLoading());
    final result = await addPurchaseUsecase.call(
      event.uniqueId,
      event.purchase,
    );

    result.fold((failure) => emit(InventoryError(message: failure.message)), (
      _,
    ) {
      emit(
        const InventoryActionSuccess(message: 'Purchase created successfully.'),
      );
      add(GetPurchasesRequested(uniqueId: event.uniqueId));
    });
  }

  Future<void> _onGetUnitFormDataRequested(
    GetUnitFormDataRequested event,
    Emitter<InventoryState> emit,
  ) async {
    // We don't want to emit loading if it's already loading something else,
    // but usually this is called when opening a dialog.
    final result = await getUnitFormDataUseCase.execute(event.uniqueId);

    result.fold((failure) => emit(InventoryError(message: failure.message)), (
      unitFormData,
    ) {
      _unitFormData = unitFormData;
      emit(UnitFormDataLoaded(unitFormData: unitFormData));
    });
  }

  Future<void> _onGetSupplierFormDataRequested(
    GetSupplierFormDataRequested event,
    Emitter<InventoryState> emit,
  ) async {
    final result = await getSupplierFormDataUseCase.execute(event.uniqueId);

    result.fold((failure) => emit(InventoryError(message: failure.message)), (
      supplierFormData,
    ) {
      _supplierFormData = supplierFormData;
      emit(SupplierFormDataLoaded(supplierFormData: supplierFormData));
    });
  }

  Future<void> _onGetIngredientFormDataRequested(
    GetIngredientFormDataRequested event,
    Emitter<InventoryState> emit,
  ) async {
    final result = await getIngredientFormDataUseCase.execute(event.uniqueId);

    result.fold((failure) => emit(InventoryError(message: failure.message)), (
      ingredientFormData,
    ) {
      _ingredientFormData = ingredientFormData;
      emit(IngredientFormDataLoaded(ingredientFormData: ingredientFormData));
    });
  }

  Future<void> _onGetPurchaseFormDataRequested(
    GetPurchaseFormDataRequested event,
    Emitter<InventoryState> emit,
  ) async {
    final result = await getPurchaseFormDataUseCase.execute(event.uniqueId);

    result.fold((failure) => emit(InventoryError(message: failure.message)), (
      purchaseFormData,
    ) {
      _purchaseFormData = purchaseFormData;
      emit(PurchaseFormDataLoaded(purchaseFormData: purchaseFormData));
    });
  }

  Future<void> _onUpdatePurchaseRequested(
    UpdatePurchaseRequested event,
    Emitter<InventoryState> emit,
  ) async {
    final result = await updatePurchaseUseCase.execute(
      event.uniqueId,
      event.purchase,
    );

    result.fold((failure) => emit(InventoryError(message: failure.message)), (
      _,
    ) {
      emit(
        const InventoryActionSuccess(message: 'Purchase updated successfully'),
      );
      // Refresh the purchases list
      add(GetPurchasesRequested(uniqueId: event.uniqueId));
    });
  }

  Future<void> _onUpdateIngredientRequested(
    UpdateIngredientRequested event,
    Emitter<InventoryState> emit,
  ) async {
    final result = await updateIngredientUseCase.execute(
      event.uniqueId,
      event.ingredient,
    );

    result.fold((failure) => emit(InventoryError(message: failure.message)), (
      _,
    ) {
      emit(
        const InventoryActionSuccess(
          message: 'Ingredient updated successfully',
        ),
      );
      // Refresh the ingredients list
      add(GetIngredientsRequested(uniqueId: event.uniqueId));
    });
  }

  Future<void> _onUpdateSupplierRequested(
    UpdateSupplierRequested event,
    Emitter<InventoryState> emit,
  ) async {
    final result = await updateSupplierUseCase.execute(
      event.uniqueId,
      event.supplier,
    );

    result.fold((failure) => emit(InventoryError(message: failure.message)), (
      _,
    ) {
      emit(
        const InventoryActionSuccess(message: 'Supplier updated successfully'),
      );
      // Refresh the suppliers list
      add(GetSuppliersRequested(uniqueId: event.uniqueId));
    });
  }

  Future<void> _onUpdateUnitRequested(
    UpdateUnitRequested event,
    Emitter<InventoryState> emit,
  ) async {
    final result = await updateUnitUseCase.execute(event.uniqueId, event.unit);

    result.fold((failure) => emit(InventoryError(message: failure.message)), (
      _,
    ) {
      emit(const InventoryActionSuccess(message: 'Unit updated successfully'));
      // Refresh the units list
      add(GetUnitsRequested(uniqueId: event.uniqueId));
    });
  }
}
