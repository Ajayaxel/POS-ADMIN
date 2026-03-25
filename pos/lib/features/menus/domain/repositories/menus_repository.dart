import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/menus/domain/entities/menu_entity.dart';
import 'package:pos/features/menus/domain/entities/menu_item_entity.dart';
import 'package:pos/features/menus/domain/entities/menu_category_entity.dart';
import 'package:pos/features/menus/domain/entities/menu_option_entity.dart';

import 'package:pos/features/menus/domain/entities/menu_form_data_entity.dart';
import 'package:pos/features/menus/domain/entities/menu_item_form_data_entity.dart';
import 'package:pos/features/menus/domain/usecases/menu_params.dart';
import 'package:pos/features/menus/domain/usecases/menu_item_params.dart';
import 'package:pos/features/menus/domain/usecases/category_params.dart';
import 'package:pos/features/menus/domain/usecases/option_params.dart';
import 'package:pos/features/menus/domain/entities/category_form_data_entity.dart';

abstract class MenusRepository {
  Future<Either<Failure, List<MenuEntity>>> getMenus(String uniqueId);
  Future<Either<Failure, List<MenuItemEntity>>> getMenuItems(String uniqueId);
  Future<Either<Failure, List<MenuCategoryEntity>>> getCategories(
    String uniqueId,
  );
  Future<Either<Failure, List<MenuOptionEntity>>> getOptions(String uniqueId);
  Future<Either<Failure, void>> deleteMenu(String uniqueId, int menuId);
  Future<Either<Failure, void>> deleteMenuItem(String uniqueId, int itemId);
  Future<Either<Failure, void>> deleteCategory(String uniqueId, int categoryId);
  Future<Either<Failure, void>> deleteOption(String uniqueId, int optionId);
  Future<Either<Failure, MenuFormDataEntity>> getMenuFormData(String uniqueId);
  Future<Either<Failure, void>> createMenu(String uniqueId, MenuParams params);
  Future<Either<Failure, void>> updateMenu(String uniqueId, MenuParams params);
  Future<Either<Failure, MenuItemFormDataEntity>> getMenuItemFormData(
    String uniqueId,
  );
  Future<Either<Failure, void>> createMenuItem(
    String uniqueId,
    MenuItemParams params,
  );
  Future<Either<Failure, void>> updateMenuItem(
    String uniqueId,
    MenuItemParams params,
  );
  Future<Either<Failure, List<dynamic>>> searchActiveBranches(
    String uniqueId,
    String query,
  );
  Future<Either<Failure, List<dynamic>>> searchActiveItems(
    String uniqueId,
    String query,
  );
  Future<Either<Failure, CategoryFormDataEntity>> getCategoryFormData(
    String uniqueId,
  );
  Future<Either<Failure, void>> createCategory(
    String uniqueId,
    CategoryParams params,
  );
  Future<Either<Failure, void>> updateCategory({
    required String uniqueId,
    required int categoryId,
    required CategoryParams params,
  });
  Future<Either<Failure, void>> createOption({
    required String uniqueId,
    required OptionParams params,
  });
  Future<Either<Failure, void>> updateOption({
    required String uniqueId,
    required int optionId,
    required OptionParams params,
  });
}
