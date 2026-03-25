import 'package:pos/features/inventory/domain/entities/ingredient_entity.dart';
import 'package:pos/features/inventory/data/models/unit_model.dart';
import 'package:pos/features/inventory/data/models/currency_model.dart';

class IngredientModel extends IngredientEntity {
  const IngredientModel({
    required super.id,
    required super.name,
    super.branchId,
    super.unitId,
    super.currencyId,
    super.costPerUnit,
    super.quantity,
    required super.returnable,
    required super.createdAt,
    required super.updatedAt,
    required super.stock,
    super.unit,
    super.currency,
    super.purchasePrice,
    super.alertQuantity,
    super.isActive,
  });

  factory IngredientModel.fromJson(Map<String, dynamic> json) {
    return IngredientModel(
      id: json['id'],
      name: json['name'],
      branchId: json['branch_id'],
      unitId: json['unit_id'],
      currencyId: json['currency_id'],
      costPerUnit: json['cost_per_unit'],
      quantity: json['quantity'],
      returnable: json['returnable'] == true || json['returnable'] == 1,
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      stock: json['stock'],
      unit: json['unit'] != null ? UnitModel.fromJson(json['unit']) : null,
      currency: json['currency'] != null
          ? CurrencyModel.fromJson(json['currency'])
          : null,
      purchasePrice: json['purchase_price'],
      alertQuantity: json['alert_quantity'],
      isActive: json['is_active'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'branch_id': branchId,
      'unit_id': unitId,
      'currency_id': currencyId,
      'cost_per_unit': costPerUnit,
      'quantity': quantity,
      'returnable': returnable,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'stock': stock,
      'unit': unit != null ? (unit as UnitModel).toJson() : null,
      'currency': currency != null
          ? (currency as CurrencyModel).toJson()
          : null,
      'purchase_price': purchasePrice,
      'alert_quantity': alertQuantity,
      'is_active': isActive,
    };
  }
}
