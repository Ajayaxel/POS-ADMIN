import 'package:equatable/equatable.dart';
import 'package:pos/features/menus/domain/entities/menu_entity.dart';
import 'package:pos/features/menus/domain/entities/menu_item_entity.dart';
import 'package:pos/features/menus/domain/entities/menu_category_entity.dart';
import 'package:pos/features/menus/domain/entities/menu_option_entity.dart';

import 'package:pos/features/menus/domain/entities/menu_form_data_entity.dart';
import 'package:pos/features/menus/domain/entities/menu_item_form_data_entity.dart';
import 'package:pos/features/menus/domain/entities/category_form_data_entity.dart';

abstract class MenusState extends Equatable {
  const MenusState();

  @override
  List<Object?> get props => [];
}

class MenusInitial extends MenusState {}

class MenusLoading extends MenusState {}

class MenusLoaded extends MenusState {
  final List<MenuEntity>? menus;
  final List<MenuItemEntity>? items;
  final List<MenuCategoryEntity>? categories;
  final List<MenuOptionEntity>? options;
  final MenuFormDataEntity? formData;
  final MenuItemFormDataEntity? menuItemFormData;
  final CategoryFormDataEntity? categoryFormData;
  final MenuFormDataEntity? optionFormData;
  final List<dynamic>? searchedBranches;
  final List<dynamic>? searchedItems;

  const MenusLoaded({
    this.menus,
    this.items,
    this.categories,
    this.options,
    this.formData,
    this.menuItemFormData,
    this.categoryFormData,
    this.optionFormData,
    this.searchedBranches,
    this.searchedItems,
  });

  MenusLoaded copyWith({
    List<MenuEntity>? menus,
    List<MenuItemEntity>? items,
    List<MenuCategoryEntity>? categories,
    List<MenuOptionEntity>? options,
    MenuFormDataEntity? formData,
    MenuItemFormDataEntity? menuItemFormData,
    CategoryFormDataEntity? categoryFormData,
    MenuFormDataEntity? optionFormData,
    List<dynamic>? searchedBranches,
    List<dynamic>? searchedItems,
  }) {
    return MenusLoaded(
      menus: menus ?? this.menus,
      items: items ?? this.items,
      categories: categories ?? this.categories,
      options: options ?? this.options,
      formData: formData ?? this.formData,
      menuItemFormData: menuItemFormData ?? this.menuItemFormData,
      categoryFormData: categoryFormData ?? this.categoryFormData,
      optionFormData: optionFormData ?? this.optionFormData,
      searchedBranches: searchedBranches ?? this.searchedBranches,
      searchedItems: searchedItems ?? this.searchedItems,
    );
  }

  @override
  List<Object?> get props => [
    menus,
    items,
    categories,
    options,
    formData,
    menuItemFormData,
    categoryFormData,
    optionFormData,
    searchedBranches,
    searchedItems,
  ];
}

class MenuFormDataLoaded extends MenusState {
  final MenuFormDataEntity formData;
  const MenuFormDataLoaded(this.formData);

  @override
  List<Object?> get props => [formData];
}

class MenusActionSuccess extends MenusState {
  final String message;
  const MenusActionSuccess(this.message);

  @override
  List<Object?> get props => [message];
}

class MenusError extends MenusState {
  final String message;
  const MenusError(this.message);

  @override
  List<Object?> get props => [message];
}
