import 'package:equatable/equatable.dart';
import 'package:pos/features/inventory/domain/entities/unit_entity.dart';
import 'package:pos/features/inventory/domain/entities/currency_entity.dart';

class IngredientEntity extends Equatable {
  final int id;
  final String name;
  final int? branchId;
  final int? unitId;
  final int? currencyId;
  final dynamic costPerUnit;
  final dynamic quantity;
  final bool returnable;
  final String createdAt;
  final String updatedAt;
  final dynamic stock;
  final UnitEntity? unit;
  final CurrencyEntity? currency;
  final num? purchasePrice;
  final int? alertQuantity;
  final bool? isActive;

  const IngredientEntity({
    required this.id,
    required this.name,
    this.branchId,
    this.unitId,
    this.currencyId,
    this.costPerUnit,
    this.quantity,
    required this.returnable,
    required this.createdAt,
    required this.updatedAt,
    required this.stock,
    this.unit,
    this.currency,
    this.purchasePrice,
    this.alertQuantity,
    this.isActive,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    branchId,
    unitId,
    currencyId,
    costPerUnit,
    quantity,
    returnable,
    createdAt,
    updatedAt,
    stock,
    unit,
    currency,
    purchasePrice,
    alertQuantity,
    isActive,
  ];
}
