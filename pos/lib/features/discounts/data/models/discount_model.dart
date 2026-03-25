import 'package:pos/features/discounts/domain/entities/discount_entity.dart';

class DiscountModel extends DiscountEntity {
  const DiscountModel({
    required super.id,
    required super.title,
    required super.branchId,
    super.note,
    required super.isActive,
    required super.fromApp,
    required super.requirePasscode,
    required super.applyAfterTaxes,
    required super.discountType,
    required super.value,
    super.maxDiscount,
    super.minSpend,
    super.maxSpend,
    super.startDate,
    super.endDate,
    super.usageLimit,
    super.perCustomerLimit,
    super.orderType,
    super.availableDay,
    super.categoryId,
    super.productId,
    required super.createdAt,
    required super.updatedAt,
    super.type,
    required super.timesUsed,
  });

  factory DiscountModel.fromJson(Map<String, dynamic> json) {
    return DiscountModel(
      id: json['id'],
      title: json['title'] ?? '',
      branchId: json['branch_id'] != null
          ? List<int>.from(json['branch_id'])
          : [],
      note: json['note'],
      isActive: json['is_active'] ?? false,
      fromApp: json['from_app'] ?? false,
      requirePasscode: json['require_passcode'] ?? false,
      applyAfterTaxes: json['apply_after_taxes'] ?? false,
      discountType: json['discount_type'] ?? '',
      value: json['value']?.toString() ?? '0.00',
      maxDiscount: json['max_discount']?.toString(),
      minSpend: json['min_spend']?.toString(),
      maxSpend: json['max_spend']?.toString(),
      startDate: json['start_date'],
      endDate: json['end_date'],
      usageLimit: json['usage_limit'],
      perCustomerLimit: json['per_customer_limit'],
      orderType: json['order_type'] != null
          ? List<String>.from(json['order_type'])
          : null,
      availableDay: json['available_day'] != null
          ? List<String>.from(json['available_day'])
          : null,
      categoryId: json['category_id'] != null
          ? List<int>.from(json['category_id'])
          : null,
      productId: json['product_id'] != null
          ? List<int>.from(json['product_id'])
          : null,
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      type: json['type'],
      timesUsed: json['times_used'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'branch_id': branchId,
      'note': note,
      'is_active': isActive,
      'from_app': fromApp,
      'require_passcode': requirePasscode,
      'apply_after_taxes': applyAfterTaxes,
      'discount_type': discountType,
      'value': value,
      'max_discount': maxDiscount,
      'min_spend': minSpend,
      'max_spend': maxSpend,
      'start_date': startDate,
      'end_date': endDate,
      'usage_limit': usageLimit,
      'per_customer_limit': perCustomerLimit,
      'order_type': orderType,
      'available_day': availableDay,
      'category_id': categoryId,
      'product_id': productId,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
      'type': type,
      'times_used': timesUsed,
    };
  }
}
