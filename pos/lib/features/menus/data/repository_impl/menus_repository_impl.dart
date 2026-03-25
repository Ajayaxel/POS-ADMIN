import 'package:dartz/dartz.dart';
import 'package:pos/core/error/exceptions.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/menus/data/datasource/menus_remote_datasource.dart';
import 'package:pos/features/menus/domain/entities/menu_entity.dart';
import 'package:pos/features/menus/domain/entities/menu_item_entity.dart';
import 'package:pos/features/menus/domain/entities/menu_category_entity.dart';
import 'package:pos/features/menus/domain/entities/menu_option_entity.dart';
import 'package:pos/features/menus/domain/entities/menu_form_data_entity.dart';
import 'package:pos/features/menus/domain/entities/menu_item_form_data_entity.dart';
import 'package:pos/features/menus/domain/repositories/menus_repository.dart';
import 'package:pos/features/menus/domain/usecases/menu_params.dart';
import 'package:pos/features/menus/domain/usecases/menu_item_params.dart';
import 'package:pos/features/menus/domain/usecases/category_params.dart';
import 'package:pos/features/menus/domain/usecases/option_params.dart';
import 'package:pos/features/menus/domain/entities/category_form_data_entity.dart';

class MenusRepositoryImpl implements MenusRepository {
  final MenusRemoteDataSource remoteDataSource;

  MenusRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<MenuEntity>>> getMenus(String uniqueId) async {
    try {
      final menus = await remoteDataSource.getMenus(uniqueId);
      return Right(menus);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<MenuItemEntity>>> getMenuItems(
    String uniqueId,
  ) async {
    try {
      final items = await remoteDataSource.getMenuItems(uniqueId);
      return Right(items);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<MenuCategoryEntity>>> getCategories(
    String uniqueId,
  ) async {
    try {
      final categories = await remoteDataSource.getCategories(uniqueId);
      return Right(categories);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<MenuOptionEntity>>> getOptions(
    String uniqueId,
  ) async {
    try {
      final options = await remoteDataSource.getOptions(uniqueId);
      return Right(options);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteMenu(String uniqueId, int menuId) async {
    try {
      await remoteDataSource.deleteMenu(uniqueId, menuId);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteMenuItem(
    String uniqueId,
    int itemId,
  ) async {
    try {
      await remoteDataSource.deleteMenuItem(uniqueId, itemId);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteCategory(
    String uniqueId,
    int categoryId,
  ) async {
    try {
      await remoteDataSource.deleteCategory(uniqueId, categoryId);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteOption(
    String uniqueId,
    int optionId,
  ) async {
    try {
      await remoteDataSource.deleteOption(uniqueId, optionId);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, MenuFormDataEntity>> getMenuFormData(
    String uniqueId,
  ) async {
    try {
      final formData = await remoteDataSource.getMenuFormData(uniqueId);
      return Right(formData);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> createMenu(
    String uniqueId,
    MenuParams params,
  ) async {
    try {
      await remoteDataSource.createMenu(uniqueId, params.toJson());
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateMenu(
    String uniqueId,
    MenuParams params,
  ) async {
    try {
      if (params.id == null)
        return Left(ServerFailure('Menu ID is required for update'));
      await remoteDataSource.updateMenu(uniqueId, params.id!, params.toJson());
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, MenuItemFormDataEntity>> getMenuItemFormData(
    String uniqueId,
  ) async {
    try {
      final formData = await remoteDataSource.getMenuItemFormData(uniqueId);
      return Right(formData);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> createMenuItem(
    String uniqueId,
    MenuItemParams params,
  ) async {
    try {
      await remoteDataSource.createMenuItem(uniqueId, params.toJson());
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateMenuItem(
    String uniqueId,
    MenuItemParams params,
  ) async {
    try {
      if (params.id == null)
        return Left(ServerFailure('Item ID is required for update'));
      await remoteDataSource.updateMenuItem(
        uniqueId,
        params.id!,
        params.toJson(),
      );
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<dynamic>>> searchActiveBranches(
    String uniqueId,
    String query,
  ) async {
    try {
      final branches = await remoteDataSource.searchActiveBranches(
        uniqueId,
        query,
      );
      return Right(branches);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<dynamic>>> searchActiveItems(
    String uniqueId,
    String query,
  ) async {
    try {
      final items = await remoteDataSource.searchActiveItems(uniqueId, query);
      return Right(items);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, CategoryFormDataEntity>> getCategoryFormData(
    String uniqueId,
  ) async {
    try {
      final formData = await remoteDataSource.getCategoryFormData(uniqueId);
      final entity = CategoryFormDataEntity(categories: formData.categories);
      return Right(entity);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> createCategory(
    String uniqueId,
    CategoryParams params,
  ) async {
    try {
      await remoteDataSource.createCategory(uniqueId, params.toJson());
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateCategory({
    required String uniqueId,
    required int categoryId,
    required CategoryParams params,
  }) async {
    try {
      await remoteDataSource.updateCategory(
        uniqueId,
        categoryId,
        params.toJson(),
      );
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> createOption({
    required String uniqueId,
    required OptionParams params,
  }) async {
    try {
      await remoteDataSource.createOption(uniqueId, params.toJson());
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateOption({
    required String uniqueId,
    required int optionId,
    required OptionParams params,
  }) async {
    try {
      await remoteDataSource.updateOption(uniqueId, optionId, params.toJson());
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
}
