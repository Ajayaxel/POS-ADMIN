import 'package:pos/features/onboarding/domain/entities/menu_setup_entity.dart';

class MenuSetupModel extends MenuSetupEntity {
  const MenuSetupModel({
    required super.categories,
    required super.items,
    required super.defaultTaxRate,
  });

  factory MenuSetupModel.fromJson(Map<String, dynamic> json) {
    // Try to find items in different possible keys
    final itemsList =
        (json['items'] as List?) ??
        (json['menu_items'] as List?) ??
        (json['products'] as List?) ??
        [];

    return MenuSetupModel(
      categories: (json['categories'] as List? ?? [])
          .map((e) => CategoryModel.fromJson(e))
          .toList(),
      items: itemsList.map((e) => MenuItemModel.fromJson(e)).toList(),
      defaultTaxRate: json['default_tax_rate']?.toString() ?? "0.00",
    );
  }
}

class CategoryModel extends CategoryEntity {
  const CategoryModel({required super.id, required super.name, super.imageUrl});

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'],
      name: json['name'] ?? '',
      imageUrl: json['image_url'],
    );
  }
}

class MenuItemModel extends MenuItemEntity {
  const MenuItemModel({
    required super.id,
    required super.name,
    super.variant,
    required super.price,
    super.tax,
    required super.isActive,
  });

  factory MenuItemModel.fromJson(Map<String, dynamic> json) {
    return MenuItemModel(
      id: json['id'],
      name: json['name'] ?? '',
      variant: json['variant'],
      price: json['price']?.toString() ?? '0.00',
      tax: json['tax']?.toString(),
      isActive: json['is_active'] == true || json['is_active'] == 1,
    );
  }
}
