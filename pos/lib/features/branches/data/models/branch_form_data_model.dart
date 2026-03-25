import 'package:pos/features/branches/domain/entities/branch_form_data_entity.dart';

class BranchFormDataModel extends BranchFormDataEntity {
  const BranchFormDataModel({
    required super.countries,
    required super.currencies,
    required super.timeZones,
    required super.orderTypes,
    required super.paymentMethods,
  });

  factory BranchFormDataModel.fromJson(Map<String, dynamic> json) {
    return BranchFormDataModel(
      countries: (json['countries'] as List)
          .map((e) => BranchCountryModel.fromJson(e))
          .toList(),
      currencies: (json['currencies'] as List)
          .map((e) => BranchCurrencyModel.fromJson(e))
          .toList(),
      timeZones: (json['timezones'] as List)
          .map((e) => BranchTimeZoneModel.fromJson(e))
          .toList(),
      orderTypes: (json['orderTypes'] as List)
          .map((e) => BranchOrderTypeModel.fromJson(e))
          .toList(),
      paymentMethods: (json['paymentMethods'] as List)
          .map((e) => BranchPaymentMethodModel.fromJson(e))
          .toList(),
    );
  }
}

class BranchCountryModel extends BranchCountryEntity {
  const BranchCountryModel({
    required super.id,
    required super.name,
    required super.currency,
  });

  factory BranchCountryModel.fromJson(Map<String, dynamic> json) {
    return BranchCountryModel(
      id: json['id'],
      name: json['name'],
      currency: json['currency'],
    );
  }
}

class BranchCurrencyModel extends BranchCurrencyEntity {
  const BranchCurrencyModel({required super.id, required super.currency});

  factory BranchCurrencyModel.fromJson(Map<String, dynamic> json) {
    return BranchCurrencyModel(id: json['id'], currency: json['currency']);
  }
}

class BranchTimeZoneModel extends BranchTimeZoneEntity {
  const BranchTimeZoneModel({
    required super.id,
    required super.name,
    required super.label,
  });

  factory BranchTimeZoneModel.fromJson(Map<String, dynamic> json) {
    return BranchTimeZoneModel(
      id: json['id'],
      name: json['name'],
      label: json['label'],
    );
  }
}

class BranchOrderTypeModel extends BranchOrderTypeEntity {
  const BranchOrderTypeModel({required super.name, required super.value});

  factory BranchOrderTypeModel.fromJson(Map<String, dynamic> json) {
    return BranchOrderTypeModel(name: json['name'], value: json['value']);
  }
}

class BranchPaymentMethodModel extends BranchPaymentMethodEntity {
  const BranchPaymentMethodModel({required super.name, required super.value});

  factory BranchPaymentMethodModel.fromJson(Map<String, dynamic> json) {
    return BranchPaymentMethodModel(name: json['name'], value: json['value']);
  }
}
