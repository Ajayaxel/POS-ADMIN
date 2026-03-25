import 'package:pos/features/menus/domain/entities/menu_item_form_data_entity.dart';
import 'package:pos/features/menus/data/models/menu_category_model.dart';
import 'package:pos/features/menus/data/models/menu_form_data_model.dart';

class MenuItemFormDataModel extends MenuItemFormDataEntity {
  const MenuItemFormDataModel({
    required super.categories,
    required super.options,
    required super.optionTypes,
  });

  factory MenuItemFormDataModel.fromJson(Map<String, dynamic> json) {
    return MenuItemFormDataModel(
      categories: (json['categories'] as List)
          .map((e) => MenuCategoryModel.fromJson(e))
          .toList(),
      options: json['options'] as List,
      optionTypes: (json['option_types'] as List)
          .map((e) => MenuTypeModel.fromJson(e))
          .toList(),
    );
  }
}
