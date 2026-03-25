import 'package:equatable/equatable.dart';

class MenuOptionValueEntity extends Equatable {
  final int id;
  final int menuOptionId;
  final String label;
  final String price;
  final String priceType;
  final int currencyId;

  const MenuOptionValueEntity({
    required this.id,
    required this.menuOptionId,
    required this.label,
    required this.price,
    required this.priceType,
    required this.currencyId,
  });

  @override
  List<Object?> get props => [
    id,
    menuOptionId,
    label,
    price,
    priceType,
    currencyId,
  ];
}

class MenuOptionEntity extends Equatable {
  final int id;
  final String name;
  final String? displayName;
  final int branchId;
  final String type;
  final bool required;
  final String createdAt;
  final List<MenuOptionValueEntity> values;

  const MenuOptionEntity({
    required this.id,
    required this.name,
    this.displayName,
    required this.branchId,
    required this.type,
    required this.required,
    required this.createdAt,
    required this.values,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    displayName,
    branchId,
    type,
    required,
    createdAt,
    values,
  ];
}
