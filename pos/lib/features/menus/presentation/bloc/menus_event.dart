import 'package:equatable/equatable.dart';

import 'package:pos/features/menus/domain/usecases/menu_params.dart';
import 'package:pos/features/menus/domain/usecases/menu_item_params.dart';
import 'package:pos/features/menus/domain/usecases/category_params.dart';
import 'package:pos/features/menus/domain/usecases/option_params.dart';

abstract class MenusEvent extends Equatable {
  const MenusEvent();

  @override
  List<Object?> get props => [];
}

class FetchMenus extends MenusEvent {
  final String uniqueId;
  const FetchMenus(this.uniqueId);

  @override
  List<Object?> get props => [uniqueId];
}

class FetchMenuItems extends MenusEvent {
  final String uniqueId;
  const FetchMenuItems(this.uniqueId);

  @override
  List<Object?> get props => [uniqueId];
}

class FetchCategories extends MenusEvent {
  final String uniqueId;
  const FetchCategories(this.uniqueId);

  @override
  List<Object?> get props => [uniqueId];
}

class FetchOptions extends MenusEvent {
  final String uniqueId;
  const FetchOptions(this.uniqueId);

  @override
  List<Object?> get props => [uniqueId];
}

class DeleteMenu extends MenusEvent {
  final String uniqueId;
  final int menuId;
  const DeleteMenu({required this.uniqueId, required this.menuId});

  @override
  List<Object?> get props => [uniqueId, menuId];
}

class DeleteMenuItem extends MenusEvent {
  final String uniqueId;
  final int itemId;
  const DeleteMenuItem({required this.uniqueId, required this.itemId});

  @override
  List<Object?> get props => [uniqueId, itemId];
}

class DeleteCategory extends MenusEvent {
  final String uniqueId;
  final int categoryId;
  const DeleteCategory({required this.uniqueId, required this.categoryId});

  @override
  List<Object?> get props => [uniqueId, categoryId];
}

class DeleteOption extends MenusEvent {
  final String uniqueId;
  final int optionId;
  const DeleteOption({required this.uniqueId, required this.optionId});

  @override
  List<Object?> get props => [uniqueId, optionId];
}

class FetchMenuFormData extends MenusEvent {
  final String uniqueId;
  const FetchMenuFormData(this.uniqueId);

  @override
  List<Object?> get props => [uniqueId];
}

class CreateMenuEvent extends MenusEvent {
  final String uniqueId;
  final MenuParams params;
  const CreateMenuEvent({required this.uniqueId, required this.params});

  @override
  List<Object?> get props => [uniqueId, params];
}

class UpdateMenuEvent extends MenusEvent {
  final String uniqueId;
  final MenuParams params;
  const UpdateMenuEvent({required this.uniqueId, required this.params});

  @override
  List<Object?> get props => [uniqueId, params];
}

class SearchBranches extends MenusEvent {
  final String uniqueId;
  final String query;
  const SearchBranches({required this.uniqueId, required this.query});

  @override
  List<Object?> get props => [uniqueId, query];
}

class SearchItems extends MenusEvent {
  final String uniqueId;
  final String query;
  const SearchItems({required this.uniqueId, required this.query});

  @override
  List<Object?> get props => [uniqueId, query];
}

class FetchMenuItemFormData extends MenusEvent {
  final String uniqueId;
  const FetchMenuItemFormData(this.uniqueId);

  @override
  List<Object?> get props => [uniqueId];
}

class CreateMenuItemEvent extends MenusEvent {
  final String uniqueId;
  final MenuItemParams params;
  const CreateMenuItemEvent({required this.uniqueId, required this.params});

  @override
  List<Object?> get props => [uniqueId, params];
}

class UpdateMenuItemEvent extends MenusEvent {
  final String uniqueId;
  final MenuItemParams params;
  const UpdateMenuItemEvent({required this.uniqueId, required this.params});

  @override
  List<Object?> get props => [uniqueId, params];
}

class FetchCategoryFormData extends MenusEvent {
  final String uniqueId;
  const FetchCategoryFormData(this.uniqueId);

  @override
  List<Object?> get props => [uniqueId];
}

class CreateCategoryEvent extends MenusEvent {
  final String uniqueId;
  final CategoryParams params;
  const CreateCategoryEvent({required this.uniqueId, required this.params});

  @override
  List<Object?> get props => [uniqueId, params];
}

class UpdateCategoryEvent extends MenusEvent {
  final String uniqueId;
  final int categoryId;
  final CategoryParams params;
  const UpdateCategoryEvent({
    required this.uniqueId,
    required this.categoryId,
    required this.params,
  });

  @override
  List<Object?> get props => [uniqueId, categoryId, params];
}

class FetchOptionFormData extends MenusEvent {
  final String uniqueId;
  const FetchOptionFormData(this.uniqueId);

  @override
  List<Object?> get props => [uniqueId];
}

class CreateOptionEvent extends MenusEvent {
  final String uniqueId;
  final OptionParams params;
  const CreateOptionEvent({required this.uniqueId, required this.params});

  @override
  List<Object?> get props => [uniqueId, params];
}

class UpdateOptionEvent extends MenusEvent {
  final String uniqueId;
  final int optionId;
  final OptionParams params;
  const UpdateOptionEvent({
    required this.uniqueId,
    required this.optionId,
    required this.params,
  });

  @override
  List<Object?> get props => [uniqueId, optionId, params];
}
