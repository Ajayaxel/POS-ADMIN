import 'package:pos/features/branches/domain/entities/branch_entity.dart';

class BranchModel extends BranchEntity {
  const BranchModel({
    required super.id,
    required super.name,
    super.email,
    super.phone,
    super.address,
    super.openingTime,
    super.closingTime,
    super.countryId,
    super.registrationNumber,
    super.currencyId,
    super.timeZoneId,
    super.orderType,
    super.cashDifferenceThreshold,
    super.paymentMethod,
    required super.lowStockAlerts,
    required super.isActive,
    required super.createdAt,
    required super.updatedAt,
  });

  factory BranchModel.fromJson(Map<String, dynamic> json) {
    return BranchModel(
      id: json['id'],
      name: json['name'] ?? '',
      email: json['email'],
      phone: json['phone']?.toString() ?? '',
      address: json['address'],
      openingTime: json['opening_time'],
      closingTime: json['closing_time'],
      countryId: json['country_id'],
      registrationNumber: json['registration_number']?.toString(),
      currencyId: json['currency_id'],
      timeZoneId: json['time_zone_id'],
      orderType: json['order_type'] != null
          ? (json['order_type'] as List).map((e) => e.toString()).toList()
          : null,
      cashDifferenceThreshold: json['cash_difference_threshold']?.toString(),
      paymentMethod: json['payment_method'] != null
          ? (json['payment_method'] as List).map((e) => e.toString()).toList()
          : null,
      lowStockAlerts: json['low_stock_alerts'] ?? false,
      isActive: json['is_active'] ?? false,
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'address': address,
      'opening_time': openingTime,
      'closing_time': closingTime,
      'country_id': countryId,
      'registration_number': registrationNumber,
      'currency_id': currencyId,
      'time_zone_id': timeZoneId,
      'order_type': orderType,
      'cash_difference_threshold': cashDifferenceThreshold,
      'payment_method': paymentMethod,
      'low_stock_alerts': lowStockAlerts,
      'is_active': isActive,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }
}
