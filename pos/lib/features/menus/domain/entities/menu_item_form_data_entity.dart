import 'package:equatable/equatable.dart';
import 'package:pos/features/menus/domain/entities/menu_category_entity.dart';
import 'package:pos/features/menus/domain/entities/menu_form_data_entity.dart';

class MenuItemFormDataEntity extends Equatable {
  final List<MenuCategoryEntity> categories;
  final List<dynamic>
  options; // Use dynamic for now if the options structure varies
  final List<MenuTypeEntity> optionTypes;

  const MenuItemFormDataEntity({
    required this.categories,
    required this.options,
    required this.optionTypes,
  });

  @override
  List<Object?> get props => [categories, options, optionTypes];
}
