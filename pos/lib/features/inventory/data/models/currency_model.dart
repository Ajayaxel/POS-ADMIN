import 'package:pos/features/inventory/domain/entities/currency_entity.dart';

class CurrencyModel extends CurrencyEntity {
  const CurrencyModel({
    required super.id,
    required super.name,
    required super.iso2,
    required super.iso3,
    super.phoneCode,
    super.currency,
    super.currencySymbol,
    super.isActive,
  });

  factory CurrencyModel.fromJson(Map<String, dynamic> json) {
    return CurrencyModel(
      id: json['id'],
      name: json['name'],
      iso2: json['iso2'],
      iso3: json['iso3'],
      phoneCode: json['phone_code'],
      currency: json['currency'],
      currencySymbol: json['currency_symbol'],
      isActive: json['is_active'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'iso2': iso2,
      'iso3': iso3,
      'phone_code': phoneCode,
      'currency': currency,
      'currency_symbol': currencySymbol,
      'is_active': isActive,
    };
  }
}
