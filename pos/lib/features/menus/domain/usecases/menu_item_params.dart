import 'package:equatable/equatable.dart';

class MenuItemParams extends Equatable {
  final int? id;
  final String name;
  final int menuItemCategoryId;
  final List<int> categoryIds;
  final double price;
  final String? variant;
  final double? tax;
  final String? variations;
  final String? image;
  final bool isActive;
  final int quantity;
  final List<IngredientParam> ingredients;
  final List<OptionParam> options;

  const MenuItemParams({
    this.id,
    required this.name,
    required this.menuItemCategoryId,
    required this.categoryIds,
    required this.price,
    this.variant,
    this.tax,
    this.variations,
    this.image,
    required this.isActive,
    this.quantity = 0,
    this.ingredients = const [],
    this.options = const [],
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'menu_item_category_id': menuItemCategoryId,
      'category_ids': categoryIds,
      'price': price,
      'variant': variant,
      'tax': tax,
      'variations': variations,
      'image': image,
      'is_active': isActive,
      'quantity': quantity,
      'ingredients': ingredients.map((e) => e.toJson()).toList(),
      'options': options.map((e) => e.toJson()).toList(),
    };
  }

  @override
  List<Object?> get props => [
    id,
    name,
    menuItemCategoryId,
    categoryIds,
    price,
    variant,
    tax,
    variations,
    image,
    isActive,
    quantity,
    ingredients,
    options,
  ];
}

class IngredientParam extends Equatable {
  final int ingredient;
  final double quantity;
  final double lossPct;
  final String? note;

  const IngredientParam({
    required this.ingredient,
    required this.quantity,
    this.lossPct = 0,
    this.note,
  });

  Map<String, dynamic> toJson() {
    return {
      'ingredient': ingredient,
      'quantity': quantity,
      'lossPct': lossPct,
      'note': note,
    };
  }

  @override
  List<Object?> get props => [ingredient, quantity, lossPct, note];
}

class OptionParam extends Equatable {
  final String name;
  final String type;
  final bool required;
  final int? templateId;
  final int? id;
  final List<OptionValueParam> values;

  const OptionParam({
    required this.name,
    required this.type,
    required this.required,
    this.templateId,
    this.id,
    this.values = const [],
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'type': type,
      'required': required,
      'template_id': templateId,
      'id': id,
      'values': values.map((e) => e.toJson()).toList(),
    };
  }

  @override
  List<Object?> get props => [name, type, required, templateId, id, values];
}

class OptionValueParam extends Equatable {
  final int? id;
  final String label;
  final double price;
  final String priceType;
  final int currencyId;

  const OptionValueParam({
    this.id,
    required this.label,
    required this.price,
    required this.priceType,
    required this.currencyId,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'label': label,
      'price': price,
      'price_type': priceType,
      'currency_id': currencyId,
    };
  }

  @override
  List<Object?> get props => [id, label, price, priceType, currencyId];
}
