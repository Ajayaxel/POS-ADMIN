import 'package:pos/features/menus/domain/entities/menu_option_entity.dart';

class MenuOptionValueModel extends MenuOptionValueEntity {
  const MenuOptionValueModel({
    required super.id,
    required super.menuOptionId,
    required super.label,
    required super.price,
    required super.priceType,
    required super.currencyId,
  });

  factory MenuOptionValueModel.fromJson(Map<String, dynamic> json) {
    return MenuOptionValueModel(
      id: json['id'],
      menuOptionId: json['menu_option_id'],
      label: json['label'],
      price: json['price'].toString(),
      priceType: json['price_type'],
      currencyId: json['currency_id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'menu_option_id': menuOptionId,
      'label': label,
      'price': price,
      'price_type': priceType,
      'currency_id': currencyId,
    };
  }
}

class MenuOptionModel extends MenuOptionEntity {
  const MenuOptionModel({
    required super.id,
    required super.name,
    super.displayName,
    required super.branchId,
    required super.type,
    required super.required,
    required super.createdAt,
    required super.values,
  });

  factory MenuOptionModel.fromJson(Map<String, dynamic> json) {
    return MenuOptionModel(
      id: json['id'],
      name: json['name'],
      displayName: json['display_name'],
      branchId: json['branch_id'] ?? 0,
      type: json['type'],
      required: json['required'] ?? false,
      createdAt: json['created_at'],
      values: (json['values'] as List)
          .map((v) => MenuOptionValueModel.fromJson(v))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'display_name': displayName,
      'branch_id': branchId,
      'type': type,
      'required': required,
      'created_at': createdAt,
      'values': values
          .map((v) => (v as MenuOptionValueModel).toJson())
          .toList(),
    };
  }
}
