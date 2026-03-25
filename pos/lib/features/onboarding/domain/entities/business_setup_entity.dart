import 'package:equatable/equatable.dart';

class CountryEntity extends Equatable {
  final int id;
  final String name;
  final String iso2;
  final String phoneCode;

  const CountryEntity({
    required this.id,
    required this.name,
    required this.iso2,
    required this.phoneCode,
  });

  @override
  List<Object?> get props => [id, name, iso2, phoneCode];
}

class BusinessTypeEntity extends Equatable {
  final String id;
  final String name;

  const BusinessTypeEntity({required this.id, required this.name});

  @override
  List<Object?> get props => [id, name];
}

class BusinessSetupEntity extends Equatable {
  final List<CountryEntity> countries;
  final List<BusinessTypeEntity> businessTypes;

  const BusinessSetupEntity({
    required this.countries,
    required this.businessTypes,
  });

  @override
  List<Object?> get props => [countries, businessTypes];
}
