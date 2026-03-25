import 'package:equatable/equatable.dart';

class BusinessSetupRequest extends Equatable {
  final String businessName;
  final String businessType;
  final int countryId;
  final String phone;
  final String pinCode;
  final String email;
  final String address;

  const BusinessSetupRequest({
    required this.businessName,
    required this.businessType,
    required this.countryId,
    required this.phone,
    required this.pinCode,
    required this.email,
    required this.address,
  });

  Map<String, dynamic> toJson() {
    return {
      'business_name': businessName,
      'business_type': businessType,
      'country_id': countryId,
      'phone': phone,
      'pin_code': pinCode,
      'email': email,
      'address': address,
    };
  }

  @override
  List<Object?> get props => [
    businessName,
    businessType,
    countryId,
    phone,
    pinCode,
    email,
    address,
  ];
}
