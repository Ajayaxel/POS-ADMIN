import 'package:equatable/equatable.dart';

class MenuSetupEntity extends Equatable {
  final List<CategoryEntity> categories;
  final List<MenuItemEntity> items;
  final String defaultTaxRate;

  const MenuSetupEntity({
    required this.categories,
    required this.items,
    required this.defaultTaxRate,
  });

  @override
  List<Object?> get props => [categories, items, defaultTaxRate];
}

class CategoryEntity extends Equatable {
  final int id;
  final String name;
  final String? imageUrl;

  const CategoryEntity({required this.id, required this.name, this.imageUrl});

  @override
  List<Object?> get props => [id, name, imageUrl];
}

class MenuItemEntity extends Equatable {
  final int id;
  final String name;
  final String? variant;
  final String price;
  final String? tax;
  final bool isActive;

  const MenuItemEntity({
    required this.id,
    required this.name,
    this.variant,
    required this.price,
    this.tax,
    required this.isActive,
  });

  @override
  List<Object?> get props => [id, name, variant, price, tax, isActive];
}
