import 'package:equatable/equatable.dart';

class MenuItemEntity extends Equatable {
  final int id;
  final String name;
  final String? variant;
  final String? description;
  final int? menuItemCategoryId;
  final String price;
  final String? tax;
  final String? sku;
  final String? gtin;
  final String? unitType;
  final String? siteVisibility;
  final String? tileLabel;
  final String? tileColor;
  final String? imagePath;
  final bool isActive;
  final int quantity;
  final int minimumQuantity;
  final String createdAt;
  final int branchId;
  final String? imageUrl;
  final String? imageFullPath;
  final List<dynamic>? categories;
  final List<dynamic>? ingredients;
  final List<dynamic>? options;

  const MenuItemEntity({
    required this.id,
    required this.name,
    this.variant,
    this.description,
    this.menuItemCategoryId,
    required this.price,
    this.tax,
    this.sku,
    this.gtin,
    this.unitType,
    this.siteVisibility,
    this.tileLabel,
    this.tileColor,
    this.imagePath,
    required this.isActive,
    required this.quantity,
    required this.minimumQuantity,
    required this.createdAt,
    required this.branchId,
    this.imageUrl,
    this.imageFullPath,
    this.categories,
    this.ingredients,
    this.options,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    variant,
    description,
    menuItemCategoryId,
    price,
    tax,
    sku,
    gtin,
    unitType,
    siteVisibility,
    tileLabel,
    tileColor,
    imagePath,
    isActive,
    quantity,
    minimumQuantity,
    createdAt,
    branchId,
    imageUrl,
    imageFullPath,
    categories,
    ingredients,
    options,
  ];
}
