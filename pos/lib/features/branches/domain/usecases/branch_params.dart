import 'package:equatable/equatable.dart';

class BranchParams extends Equatable {
  final int? id;
  final String name;
  final String email;
  final String phone;
  final String address;
  final int countryId;
  final String registrationNumber;
  final int currencyId;
  final int timeZoneId;
  final List<String> orderType;
  final double cashDifferenceThreshold;
  final List<String> paymentMethod;
  final bool isActive;
  final String openingTime;
  final String closingTime;

  const BranchParams({
    this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.address,
    required this.countryId,
    required this.registrationNumber,
    required this.currencyId,
    required this.timeZoneId,
    required this.orderType,
    required this.cashDifferenceThreshold,
    required this.paymentMethod,
    required this.isActive,
    required this.openingTime,
    required this.closingTime,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'address': address,
      'country_id': countryId,
      'registration_number': registrationNumber,
      'currency_id': currencyId,
      'time_zone_id': timeZoneId,
      'order_type': orderType,
      'cash_difference_threshold': cashDifferenceThreshold,
      'payment_method': paymentMethod,
      'is_active': isActive,
      'opening_time': openingTime,
      'closing_time': closingTime,
    };
  }

  @override
  List<Object?> get props => [
    id,
    name,
    email,
    phone,
    address,
    countryId,
    registrationNumber,
    currencyId,
    timeZoneId,
    orderType,
    cashDifferenceThreshold,
    paymentMethod,
    isActive,
    openingTime,
    closingTime,
  ];
}
