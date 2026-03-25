import 'package:equatable/equatable.dart';

class BranchFormDataEntity extends Equatable {
  final List<BranchCountryEntity> countries;
  final List<BranchCurrencyEntity> currencies;
  final List<BranchTimeZoneEntity> timeZones;
  final List<BranchOrderTypeEntity> orderTypes;
  final List<BranchPaymentMethodEntity> paymentMethods;

  const BranchFormDataEntity({
    required this.countries,
    required this.currencies,
    required this.timeZones,
    required this.orderTypes,
    required this.paymentMethods,
  });

  @override
  List<Object?> get props => [
    countries,
    currencies,
    timeZones,
    orderTypes,
    paymentMethods,
  ];
}

class BranchCountryEntity extends Equatable {
  final int id;
  final String name;
  final String currency;

  const BranchCountryEntity({
    required this.id,
    required this.name,
    required this.currency,
  });

  @override
  List<Object?> get props => [id, name, currency];
}

class BranchCurrencyEntity extends Equatable {
  final int id;
  final String currency;

  const BranchCurrencyEntity({required this.id, required this.currency});

  @override
  List<Object?> get props => [id, currency];
}

class BranchTimeZoneEntity extends Equatable {
  final int id;
  final String name;
  final String label;

  const BranchTimeZoneEntity({
    required this.id,
    required this.name,
    required this.label,
  });

  @override
  List<Object?> get props => [id, name, label];
}

class BranchOrderTypeEntity extends Equatable {
  final String name;
  final String value;

  const BranchOrderTypeEntity({required this.name, required this.value});

  @override
  List<Object?> get props => [name, value];
}

class BranchPaymentMethodEntity extends Equatable {
  final String name;
  final String value;

  const BranchPaymentMethodEntity({required this.name, required this.value});

  @override
  List<Object?> get props => [name, value];
}
