import 'package:equatable/equatable.dart';

class DiscountEntity extends Equatable {
  final int id;
  final String title;
  final List<int> branchId;
  final String? note;
  final bool isActive;
  final bool fromApp;
  final bool requirePasscode;
  final bool applyAfterTaxes;
  final String discountType;
  final String value;
  final String? maxDiscount;
  final String? minSpend;
  final String? maxSpend;
  final String? startDate;
  final String? endDate;
  final int? usageLimit;
  final int? perCustomerLimit;
  final List<String>? orderType;
  final List<String>? availableDay;
  final List<int>? categoryId;
  final List<int>? productId;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? type;
  final int timesUsed;

  const DiscountEntity({
    required this.id,
    required this.title,
    required this.branchId,
    this.note,
    required this.isActive,
    required this.fromApp,
    required this.requirePasscode,
    required this.applyAfterTaxes,
    required this.discountType,
    required this.value,
    this.maxDiscount,
    this.minSpend,
    this.maxSpend,
    this.startDate,
    this.endDate,
    this.usageLimit,
    this.perCustomerLimit,
    this.orderType,
    this.availableDay,
    this.categoryId,
    this.productId,
    required this.createdAt,
    required this.updatedAt,
    this.type,
    required this.timesUsed,
  });

  @override
  List<Object?> get props => [
    id,
    title,
    branchId,
    isActive,
    discountType,
    value,
    timesUsed,
    orderType,
    availableDay,
    categoryId,
    productId,
    createdAt,
  ];
}
