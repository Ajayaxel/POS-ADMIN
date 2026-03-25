import 'package:pos/features/inventory/domain/entities/purchase_item_entity.dart';

class PurchaseItemModel extends PurchaseItemEntity {
  const PurchaseItemModel({
    required super.ingredientId,
    required super.quantity,
    required super.unitCost,
    required super.taxAmount,
    required super.discountAmount,
  });

  factory PurchaseItemModel.fromJson(Map<String, dynamic> json) {
    return PurchaseItemModel(
      ingredientId: json['ingredient_id'],
      quantity: json['quantity'],
      unitCost: json['unit_cost'] ?? json['unit_price'] ?? 0,
      taxAmount: json['tax_amount'],
      discountAmount: json['discount_amount'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'ingredient_id': ingredientId,
      'quantity': quantity,
      'unit_cost': unitCost,
      'tax_amount': taxAmount,
      'discount_amount': discountAmount,
    };
  }
}
