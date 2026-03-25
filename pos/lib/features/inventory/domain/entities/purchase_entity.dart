import 'package:equatable/equatable.dart';
import 'package:pos/features/inventory/domain/entities/branch_entity.dart';
import 'package:pos/features/inventory/domain/entities/supplier_entity.dart';
import 'package:pos/features/inventory/domain/entities/currency_entity.dart';
import 'package:pos/features/inventory/domain/entities/purchase_item_entity.dart';

class PurchaseEntity extends Equatable {
  final int id;
  final int branchId;
  final int supplierId;
  final int? currencyId;
  final String tax;
  final String discount;
  final String? expectedDate;
  final String? notes;
  final String status;
  final String referenceNo;
  final String total;
  final String? createdAt;
  final String? updatedAt;
  final BranchEntity? branch;
  final SupplierEntity? supplier;
  final CurrencyEntity? currency;
  final String? date;
  final int? kitchenId;
  final num? taxAmount;
  final num? discountAmount;
  final num? shippingCharges;
  final num? otherCharges;
  final List<PurchaseItemEntity>? items;

  const PurchaseEntity({
    required this.id,
    required this.branchId,
    required this.supplierId,
    this.currencyId,
    required this.tax,
    required this.discount,
    this.expectedDate,
    this.notes,
    required this.status,
    required this.referenceNo,
    required this.total,
    this.createdAt,
    this.updatedAt,
    this.branch,
    this.supplier,
    this.currency,
    this.date,
    this.kitchenId,
    this.taxAmount,
    this.discountAmount,
    this.shippingCharges,
    this.otherCharges,
    this.items,
  });

  @override
  List<Object?> get props => [
    id,
    branchId,
    supplierId,
    currencyId,
    tax,
    discount,
    expectedDate,
    notes,
    status,
    referenceNo,
    total,
    createdAt,
    updatedAt,
    branch,
    supplier,
    currency,
    date,
    kitchenId,
    taxAmount,
    discountAmount,
    shippingCharges,
    otherCharges,
    items,
  ];
}
