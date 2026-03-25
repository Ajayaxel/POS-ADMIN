import 'package:pos/features/onboarding/domain/entities/business_setup_entity.dart';

class CountryModel extends CountryEntity {
  const CountryModel({
    required super.id,
    required super.name,
    required super.iso2,
    required super.phoneCode,
  });

  factory CountryModel.fromJson(Map<String, dynamic> json) {
    return CountryModel(
      id: json['id'],
      name: json['name'],
      iso2: json['iso2'],
      phoneCode: json['phone_code'],
    );
  }
}

class BusinessTypeModel extends BusinessTypeEntity {
  const BusinessTypeModel({required super.id, required super.name});

  factory BusinessTypeModel.fromJson(Map<String, dynamic> json) {
    return BusinessTypeModel(id: json['id'].toString(), name: json['name']);
  }
}

class BusinessSetupModel extends BusinessSetupEntity {
  const BusinessSetupModel({
    required super.countries,
    required super.businessTypes,
  });

  factory BusinessSetupModel.fromJson(Map<String, dynamic> json) {
    return BusinessSetupModel(
      countries: (json['countries'] as List)
          .map((c) => CountryModel.fromJson(c))
          .toList(),
      businessTypes: (json['business_types'] as List)
          .map((b) => BusinessTypeModel.fromJson(b))
          .toList(),
    );
  }
}
