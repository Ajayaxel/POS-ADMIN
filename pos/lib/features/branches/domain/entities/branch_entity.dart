import 'package:equatable/equatable.dart';

class BranchEntity extends Equatable {
  final int id;
  final String name;
  final String? email;
  final String? phone;
  final String? address;
  final String? openingTime;
  final String? closingTime;
  final int? countryId;
  final String? registrationNumber;
  final int? currencyId;
  final int? timeZoneId;
  final List<String>? orderType;
  final String? cashDifferenceThreshold;
  final List<String>? paymentMethod;
  final bool lowStockAlerts;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;

  const BranchEntity({
    required this.id,
    required this.name,
    this.email,
    this.phone,
    this.address,
    this.openingTime,
    this.closingTime,
    this.countryId,
    this.registrationNumber,
    this.currencyId,
    this.timeZoneId,
    this.orderType,
    this.cashDifferenceThreshold,
    this.paymentMethod,
    required this.lowStockAlerts,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    email,
    phone,
    address,
    openingTime,
    closingTime,
    countryId,
    registrationNumber,
    currencyId,
    timeZoneId,
    orderType,
    cashDifferenceThreshold,
    paymentMethod,
    lowStockAlerts,
    isActive,
    createdAt,
    updatedAt,
  ];
}
