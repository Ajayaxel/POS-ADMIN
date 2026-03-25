import 'package:equatable/equatable.dart';

class CurrencyEntity extends Equatable {
  final int id;
  final String name;
  final String iso2;
  final String iso3;
  final String? phoneCode;
  final String? currency;
  final String? currencySymbol;
  final int? isActive;

  const CurrencyEntity({
    required this.id,
    required this.name,
    required this.iso2,
    required this.iso3,
    this.phoneCode,
    this.currency,
    this.currencySymbol,
    this.isActive,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    iso2,
    iso3,
    phoneCode,
    currency,
    currencySymbol,
    isActive,
  ];
}
