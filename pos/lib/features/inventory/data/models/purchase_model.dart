import 'package:pos/features/inventory/domain/entities/purchase_entity.dart';
import 'package:pos/features/inventory/data/models/branch_model.dart';
import 'package:pos/features/inventory/data/models/supplier_model.dart';
import 'package:pos/features/inventory/data/models/currency_model.dart';
import 'package:pos/features/inventory/data/models/purchase_item_model.dart';

class PurchaseModel extends PurchaseEntity {
  const PurchaseModel({
    required super.id,
    required super.branchId,
    required super.supplierId,
    super.currencyId,
    required super.tax,
    required super.discount,
    super.expectedDate,
    super.notes,
    required super.status,
    required super.referenceNo,
    required super.total,
    required super.createdAt,
    required super.updatedAt,
    super.branch,
    super.supplier,
    super.currency,
    super.date,
    super.kitchenId,
    super.taxAmount,
    super.discountAmount,
    super.shippingCharges,
    super.otherCharges,
    super.items,
  });

  factory PurchaseModel.fromJson(Map<String, dynamic> json) {
    return PurchaseModel(
      id: json['id'],
      branchId: json['branch_id'],
      supplierId: json['supplier_id'],
      currencyId: json['currency_id'],
      tax: json['tax'].toString(),
      discount: json['discount'].toString(),
      expectedDate: json['expected_date'],
      notes: json['notes'] ?? json['note'],
      status: json['status'],
      referenceNo: json['reference_no'],
      total: json['total'].toString(),
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      branch: json['branch'] != null
          ? BranchModel.fromJson(json['branch'])
          : null,
      supplier: json['supplier'] != null
          ? SupplierModel.fromJson(json['supplier'])
          : null,
      currency: json['currency'] != null
          ? CurrencyModel.fromJson(json['currency'])
          : null,
      date: json['date'],
      kitchenId: json['kitchen_id'],
      taxAmount: json['tax_amount'],
      discountAmount: json['discount_amount'],
      shippingCharges: json['shipping_charges'],
      otherCharges: json['other_charges'],
      items: json['items'] != null
          ? (json['items'] as List)
                .map((e) => PurchaseItemModel.fromJson(e))
                .toList()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'supplier_id': supplierId,
      'branch_id': branchId,
      'date': date,
      'reference_no': referenceNo,
      'status': status,
      'kitchen_id': kitchenId,
      'tax_amount': taxAmount,
      'discount_amount': discountAmount,
      'shipping_charges': shippingCharges,
      'other_charges': otherCharges,
      'note': notes,
      'items': items != null
          ? items!.cast<PurchaseItemModel>().map((e) => e.toJson()).toList()
          : null,
    };
  }
}
