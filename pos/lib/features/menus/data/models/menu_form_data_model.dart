import 'package:pos/features/menus/domain/entities/menu_form_data_entity.dart';

class MenuFormDataModel extends MenuFormDataEntity {
  const MenuFormDataModel({
    required super.branches,
    required super.types,
    required super.priceTypes,
  });

  factory MenuFormDataModel.fromJson(Map<String, dynamic> json) {
    return MenuFormDataModel(
      branches: (json['branches'] as List)
          .map((e) => BranchModel.fromJson(e))
          .toList(),
      types: (json['types'] as List)
          .map((e) => MenuTypeModel.fromJson(e))
          .toList(),
      priceTypes: List<String>.from(json['price_types']),
    );
  }
}

class BranchModel extends BranchEntity {
  const BranchModel({required super.id, required super.name});

  factory BranchModel.fromJson(Map<String, dynamic> json) {
    return BranchModel(id: json['id'], name: json['name']);
  }
}

class MenuTypeModel extends MenuTypeEntity {
  const MenuTypeModel({required super.label, required super.value});

  factory MenuTypeModel.fromJson(Map<String, dynamic> json) {
    return MenuTypeModel(label: json['label'], value: json['value']);
  }
}
