import 'package:dio/dio.dart';
import 'dart:io';
import 'package:pos/core/error/exceptions.dart';
import 'package:pos/core/network/api_constants.dart';
import 'package:pos/features/menus/data/models/menu_model.dart';
import 'package:pos/features/menus/data/models/menu_item_model.dart';
import 'package:pos/features/menus/data/models/menu_category_model.dart';
import 'package:pos/features/menus/data/models/menu_option_model.dart';
import 'package:pos/features/menus/data/models/menu_form_data_model.dart';
import 'package:pos/features/menus/data/models/menu_item_form_data_model.dart';
import 'package:pos/features/menus/data/models/category_form_data_model.dart';

abstract class MenusRemoteDataSource {
  Future<List<MenuModel>> getMenus(String uniqueId);
  Future<List<MenuItemModel>> getMenuItems(String uniqueId);
  Future<List<MenuCategoryModel>> getCategories(String uniqueId);
  Future<List<MenuOptionModel>> getOptions(String uniqueId);
  Future<void> deleteMenu(String uniqueId, int menuId);
  Future<void> deleteMenuItem(String uniqueId, int itemId);
  Future<void> deleteCategory(String uniqueId, int categoryId);
  Future<void> deleteOption(String uniqueId, int optionId);
  Future<MenuFormDataModel> getMenuFormData(String uniqueId);
  Future<void> createMenu(String uniqueId, Map<String, dynamic> menuData);
  Future<void> updateMenu(
    String uniqueId,
    int menuId,
    Map<String, dynamic> menuData,
  );
  Future<MenuItemFormDataModel> getMenuItemFormData(String uniqueId);
  Future<void> createMenuItem(String uniqueId, Map<String, dynamic> itemData);
  Future<void> updateMenuItem(
    String uniqueId,
    int itemId,
    Map<String, dynamic> itemData,
  );
  Future<List<dynamic>> searchActiveBranches(String uniqueId, String query);
  Future<List<dynamic>> searchActiveItems(String uniqueId, String query);
  Future<CategoryFormDataModel> getCategoryFormData(String uniqueId);
  Future<void> createCategory(
    String uniqueId,
    Map<String, dynamic> categoryData,
  );
  Future<void> updateCategory(
    String uniqueId,
    int categoryId,
    Map<String, dynamic> categoryData,
  );
  Future<void> createOption(String uniqueId, Map<String, dynamic> optionData);
  Future<void> updateOption(
    String uniqueId,
    int optionId,
    Map<String, dynamic> optionData,
  );
}

class MenusRemoteDataSourceImpl implements MenusRemoteDataSource {
  final Dio dio;

  MenusRemoteDataSourceImpl({required this.dio});

  @override
  Future<List<MenuModel>> getMenus(String uniqueId) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/menu/menus',
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['status'] == true) {
          return (data['data'] as List)
              .map((item) => MenuModel.fromJson(item))
              .toList();
        } else {
          throw ServerException(
            message: data['message'] ?? 'Failed to fetch menus',
          );
        }
      } else {
        throw ServerException(
          message: 'Server error',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      print('Get Menus Error: ${e.response?.data}');
      throw ServerException(
        message: e.response?.data['message'] ?? 'Network error',
        statusCode: e.response?.statusCode,
      );
    } catch (e) {
      if (e is ServerException) rethrow;
      throw UnknownException(e.toString());
    }
  }

  @override
  Future<List<MenuItemModel>> getMenuItems(String uniqueId) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/menu/items',
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['status'] == true) {
          print('Get Menu Items SUCCESS');
          // The items API returns a paginated structure: "data": { "data": [...] }
          final List itemsData = data['data']['data'];
          return itemsData.map((item) => MenuItemModel.fromJson(item)).toList();
        } else {
          throw ServerException(
            message: data['message'] ?? 'Failed to fetch items',
          );
        }
      } else {
        throw ServerException(
          message: 'Server error',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      print('Get Menu Items Error: ${e.response?.data}');
      throw ServerException(
        message: e.response?.data['message'] ?? 'Network error',
        statusCode: e.response?.statusCode,
      );
    } catch (e) {
      print('Get Menu Items UNKNOWN ERROR: $e');
      if (e is ServerException) rethrow;
      throw UnknownException(e.toString());
    }
  }

  @override
  Future<List<MenuCategoryModel>> getCategories(String uniqueId) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/menu/categories',
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['status'] == true) {
          print('Get Categories SUCCESS');
          return (data['data'] as List)
              .map((item) => MenuCategoryModel.fromJson(item))
              .toList();
        } else {
          throw ServerException(
            message: data['message'] ?? 'Failed to fetch categories',
          );
        }
      } else {
        throw ServerException(
          message: 'Server error',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      print('Get Categories Error: ${e.response?.data}');
      throw ServerException(
        message: e.response?.data['message'] ?? 'Network error',
        statusCode: e.response?.statusCode,
      );
    } catch (e) {
      print('Get Categories UNKNOWN ERROR: $e');
      if (e is ServerException) rethrow;
      throw UnknownException(e.toString());
    }
  }

  @override
  Future<List<MenuOptionModel>> getOptions(String uniqueId) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/menu/options',
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['status'] == true) {
          print('Get Options SUCCESS');
          return (data['data'] as List)
              .map((item) => MenuOptionModel.fromJson(item))
              .toList();
        } else {
          throw ServerException(
            message: data['message'] ?? 'Failed to fetch options',
          );
        }
      } else {
        throw ServerException(
          message: 'Server error',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      print('Get Options Error: ${e.response?.data}');
      throw ServerException(
        message: e.response?.data['message'] ?? 'Network error',
        statusCode: e.response?.statusCode,
      );
    } catch (e) {
      print('Get Options UNKNOWN ERROR: $e');
      if (e is ServerException) rethrow;
      throw UnknownException(e.toString());
    }
  }

  @override
  Future<void> deleteMenu(String uniqueId, int menuId) async {
    try {
      final response = await dio.delete(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/menu/menus/$menuId',
      );

      if (response.statusCode != 200) {
        throw ServerException(
          message: response.data['message'] ?? 'Failed to delete menu',
        );
      }
    } on DioException catch (e) {
      print('Delete Menu Error: ${e.response?.data}');
      throw ServerException(
        message: e.response?.data['message'] ?? 'Network error',
        statusCode: e.response?.statusCode,
      );
    } catch (e) {
      if (e is ServerException) rethrow;
      throw UnknownException(e.toString());
    }
  }

  @override
  Future<void> deleteMenuItem(String uniqueId, int itemId) async {
    try {
      final response = await dio.delete(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/menu/items/$itemId',
      );

      if (response.statusCode != 200) {
        throw ServerException(
          message: response.data['message'] ?? 'Failed to delete item',
        );
      }
    } on DioException catch (e) {
      print('Delete Menu Item Error: ${e.response?.data}');
      throw ServerException(
        message: e.response?.data['message'] ?? 'Network error',
        statusCode: e.response?.statusCode,
      );
    } catch (e) {
      if (e is ServerException) rethrow;
      throw UnknownException(e.toString());
    }
  }

  @override
  Future<void> deleteCategory(String uniqueId, int categoryId) async {
    try {
      final response = await dio.delete(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/menu/categories/$categoryId',
      );

      if (response.statusCode != 200) {
        throw ServerException(
          message: response.data['message'] ?? 'Failed to delete category',
        );
      }
    } on DioException catch (e) {
      print('Delete Category Error: ${e.response?.data}');
      throw ServerException(
        message: e.response?.data['message'] ?? 'Network error',
        statusCode: e.response?.statusCode,
      );
    } catch (e) {
      if (e is ServerException) rethrow;
      throw UnknownException(e.toString());
    }
  }

  @override
  Future<void> deleteOption(String uniqueId, int optionId) async {
    try {
      final response = await dio.delete(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/menu/options/$optionId',
      );

      if (response.statusCode != 200) {
        throw ServerException(
          message: response.data['message'] ?? 'Failed to delete option',
        );
      }
    } on DioException catch (e) {
      print('Delete Option Error: ${e.response?.data}');
      throw ServerException(
        message: e.response?.data['message'] ?? 'Network error',
        statusCode: e.response?.statusCode,
      );
    } catch (e) {
      if (e is ServerException) rethrow;
      throw UnknownException(e.toString());
    }
  }

  @override
  Future<MenuFormDataModel> getMenuFormData(String uniqueId) async {
    final url =
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/menu/options/form-data';
    print('Fetching Menu Form Data from: $url');
    try {
      final response = await dio.get(url);
      print('Get Menu Form Data Response: ${response.data}');

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['status'] == true) {
          print('Get Menu Form Data SUCCESS');
          return MenuFormDataModel.fromJson(data['data']);
        } else {
          throw ServerException(
            message: data['message'] ?? 'Failed to fetch form data',
          );
        }
      } else {
        throw ServerException(
          message: 'Server error',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      print('Get Menu Form Data ERROR: ${e.response?.data}');
      throw ServerException(
        message: e.response?.data['message'] ?? 'Network error',
        statusCode: e.response?.statusCode,
      );
    } catch (e) {
      print('Get Menu Form Data UNKNOWN ERROR: $e');
      if (e is ServerException) rethrow;
      throw UnknownException(e.toString());
    }
  }

  @override
  Future<void> createMenu(
    String uniqueId,
    Map<String, dynamic> menuData,
  ) async {
    print('Creating Menu with Data: $menuData');
    try {
      final response = await dio.post(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/menu/menus',
        data: menuData,
      );
      print('Create Menu Response: ${response.data}');

      if (response.statusCode != 200 && response.statusCode != 201) {
        throw ServerException(
          message: response.data['message'] ?? 'Failed to create menu',
        );
      }
      print('Create Menu SUCCESS');
    } on DioException catch (e) {
      print('Create Menu ERROR: ${e.response?.data}');
      throw ServerException(
        message: e.response?.data['message'] ?? 'Network error',
        statusCode: e.response?.statusCode,
      );
    } catch (e) {
      print('Create Menu UNKNOWN ERROR: $e');
      if (e is ServerException) rethrow;
      throw UnknownException(e.toString());
    }
  }

  @override
  Future<void> updateMenu(
    String uniqueId,
    int menuId,
    Map<String, dynamic> menuData,
  ) async {
    try {
      final response = await dio.put(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/menu/menus/$menuId',
        data: menuData,
      );
      print('Update Menu Response: ${response.data}');

      if (response.statusCode != 200) {
        throw ServerException(
          message: response.data['message'] ?? 'Failed to update menu',
        );
      }
      print('Update Menu SUCCESS');
    } on DioException catch (e) {
      print('Update Menu ERROR: ${e.response?.data}');
      throw ServerException(
        message: e.response?.data['message'] ?? 'Network error',
        statusCode: e.response?.statusCode,
      );
    } catch (e) {
      print('Update Menu UNKNOWN ERROR: $e');
      if (e is ServerException) rethrow;
      throw UnknownException(e.toString());
    }
  }

  @override
  Future<MenuItemFormDataModel> getMenuItemFormData(String uniqueId) async {
    final url =
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/menu/items/form-data';
    print('Fetching Menu Item Form Data from: $url');
    try {
      final response = await dio.get(url);
      print('Get Menu Item Form Data Response: ${response.data}');

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['status'] == true) {
          print('Get Menu Item Form Data SUCCESS');
          return MenuItemFormDataModel.fromJson(data['data']);
        } else {
          throw ServerException(
            message: data['message'] ?? 'Failed to fetch item form data',
          );
        }
      } else {
        throw ServerException(
          message: 'Server error',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      print('Get Menu Item Form Data ERROR: ${e.response?.data}');
      throw ServerException(
        message: e.response?.data['message'] ?? 'Network error',
        statusCode: e.response?.statusCode,
      );
    } catch (e) {
      print('Get Menu Item Form Data UNKNOWN ERROR: $e');
      if (e is ServerException) rethrow;
      throw UnknownException(e.toString());
    }
  }

  @override
  Future<void> createMenuItem(
    String uniqueId,
    Map<String, dynamic> itemData,
  ) async {
    print('Creating Menu Item with Data: $itemData');
    try {
      Object data = itemData;
      String? imagePath = itemData['image'];

      if (imagePath != null && File(imagePath).existsSync()) {
        final Map<String, dynamic> finalMap = Map<String, dynamic>.from(
          itemData,
        );
        // Convert bool to 1/0 for FormData
        finalMap['is_active'] = finalMap['is_active'] == true ? 1 : 0;

        final formData = FormData();

        // Add all fields except image and lists
        finalMap.forEach((key, value) {
          if (key != 'image' && value is! List) {
            formData.fields.add(MapEntry(key, value.toString()));
          }
        });

        // Add lists with [] suffix
        if (itemData['category_ids'] is List) {
          for (var id in itemData['category_ids']) {
            formData.fields.add(MapEntry('category_ids[]', id.toString()));
          }
        }

        // Add other lists if they exist (ingredients, options)
        // For now focusing on categories as per error

        formData.files.add(
          MapEntry(
            'image',
            await MultipartFile.fromFile(
              imagePath,
              filename: imagePath.split('/').last,
            ),
          ),
        );
        data = formData;
      }

      final response = await dio.post(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/menu/items',
        data: data,
      );
      print('Create Menu Item Response: ${response.data}');

      if (response.statusCode != 200 && response.statusCode != 201) {
        throw ServerException(
          message: response.data['message'] ?? 'Failed to create item',
        );
      }
      print('Create Menu Item SUCCESS');
    } on DioException catch (e) {
      print('Create Menu Item ERROR: ${e.response?.data}');
      throw ServerException(
        message: e.response?.data['message'] ?? 'Network error',
        statusCode: e.response?.statusCode,
      );
    } catch (e) {
      print('Create Menu Item UNKNOWN ERROR: $e');
      if (e is ServerException) rethrow;
      throw UnknownException(e.toString());
    }
  }

  @override
  Future<void> updateMenuItem(
    String uniqueId,
    int itemId,
    Map<String, dynamic> itemData,
  ) async {
    print('Updating Menu Item ($itemId) with Data: $itemData');
    try {
      Object data = itemData;
      String? imagePath = itemData['image'];

      if (imagePath != null && File(imagePath).existsSync()) {
        final Map<String, dynamic> finalMap = Map<String, dynamic>.from(
          itemData,
        );
        finalMap['is_active'] = finalMap['is_active'] == true ? 1 : 0;

        final formData = FormData();
        finalMap.forEach((key, value) {
          if (key != 'image' && value is! List) {
            formData.fields.add(MapEntry(key, value.toString()));
          }
        });

        if (itemData['category_ids'] is List) {
          for (var id in itemData['category_ids']) {
            formData.fields.add(MapEntry('category_ids[]', id.toString()));
          }
        }

        formData.files.add(
          MapEntry(
            'image',
            await MultipartFile.fromFile(
              imagePath,
              filename: imagePath.split('/').last,
            ),
          ),
        );
        // Some backends require _method: PUT when using FormData for updates
        formData.fields.add(const MapEntry('_method', 'PUT'));
        data = formData;
      }

      // If using FormData with _method: PUT, use dio.post instead of dio.put
      final response = data is FormData
          ? await dio.post(
              '${ApiConstants.baseUrl}/api/$uniqueId/admin/menu/items/$itemId',
              data: data,
            )
          : await dio.put(
              '${ApiConstants.baseUrl}/api/$uniqueId/admin/menu/items/$itemId',
              data: data,
            );
      print('Update Menu Item Response: ${response.data}');

      if (response.statusCode != 200) {
        throw ServerException(
          message: response.data['message'] ?? 'Failed to update item',
        );
      }
      print('Update Menu Item SUCCESS');
    } on DioException catch (e) {
      print('Update Menu Item ERROR: ${e.response?.data}');
      throw ServerException(
        message: e.response?.data['message'] ?? 'Network error',
        statusCode: e.response?.statusCode,
      );
    } catch (e) {
      print('Update Menu Item UNKNOWN ERROR: $e');
      if (e is ServerException) rethrow;
      throw UnknownException(e.toString());
    }
  }

  @override
  Future<List<dynamic>> searchActiveBranches(
    String uniqueId,
    String query,
  ) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/branches/search-active-branches',
        queryParameters: {'query': query},
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['status'] == true) {
          return data['data'] as List;
        } else {
          throw ServerException(
            message: data['message'] ?? 'Failed to search branches',
          );
        }
      } else {
        throw ServerException(
          message: 'Server error',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      print('Search Branches Error: ${e.response?.data}');
      throw ServerException(
        message: e.response?.data['message'] ?? 'Network error',
        statusCode: e.response?.statusCode,
      );
    } catch (e) {
      if (e is ServerException) rethrow;
      throw UnknownException(e.toString());
    }
  }

  @override
  Future<List<dynamic>> searchActiveItems(String uniqueId, String query) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/menu/items/search-active-items',
        queryParameters: {'query': query},
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['status'] == true) {
          return data['data'] as List;
        } else {
          throw ServerException(
            message: data['message'] ?? 'Failed to search items',
          );
        }
      } else {
        throw ServerException(
          message: 'Server error',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      print('Search Items Error: ${e.response?.data}');
      throw ServerException(
        message: e.response?.data['message'] ?? 'Network error',
        statusCode: e.response?.statusCode,
      );
    } catch (e) {
      if (e is ServerException) rethrow;
      throw UnknownException(e.toString());
    }
  }

  @override
  Future<CategoryFormDataModel> getCategoryFormData(String uniqueId) async {
    final url =
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/menu/categories/form-data';
    print('Fetching Category Form Data from: $url');
    try {
      final response = await dio.get(url);
      print('Get Category Form Data Response: ${response.data}');

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['status'] == true) {
          print('Get Category Form Data SUCCESS');
          return CategoryFormDataModel.fromJson(data['data']);
        } else {
          throw ServerException(
            message: data['message'] ?? 'Failed to fetch category form data',
          );
        }
      } else {
        throw ServerException(
          message: 'Server error',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      print('Get Category Form Data ERROR: ${e.response?.data}');
      throw ServerException(
        message: e.response?.data['message'] ?? 'Network error',
        statusCode: e.response?.statusCode,
      );
    } catch (e) {
      print('Get Category Form Data UNKNOWN ERROR: $e');
      if (e is ServerException) rethrow;
      throw UnknownException(e.toString());
    }
  }

  @override
  Future<void> createCategory(
    String uniqueId,
    Map<String, dynamic> categoryData,
  ) async {
    print('Creating Category with Data: $categoryData');
    try {
      Object data = categoryData;
      String? imagePath = categoryData['image'];

      if (imagePath != null && File(imagePath).existsSync()) {
        final Map<String, dynamic> finalMap = Map<String, dynamic>.from(
          categoryData,
        );
        finalMap['is_active'] = finalMap['is_active'] == true ? 1 : 0;

        final formData = FormData();
        finalMap.forEach((key, value) {
          if (key != 'image') {
            formData.fields.add(MapEntry(key, value?.toString() ?? ''));
          }
        });

        formData.files.add(
          MapEntry(
            'image',
            await MultipartFile.fromFile(
              imagePath,
              filename: imagePath.split('/').last,
            ),
          ),
        );
        data = formData;
      }

      final response = await dio.post(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/menu/categories',
        data: data,
      );
      print('Create Category Response: ${response.data}');

      if (response.statusCode != 200 && response.statusCode != 201) {
        throw ServerException(
          message: response.data['message'] ?? 'Failed to create category',
        );
      }
      print('Create Category SUCCESS');
    } on DioException catch (e) {
      print('Create Category ERROR: ${e.response?.data}');
      throw ServerException(
        message: e.response?.data['message'] ?? 'Network error',
        statusCode: e.response?.statusCode,
      );
    } catch (e) {
      print('Create Category UNKNOWN ERROR: $e');
      if (e is ServerException) rethrow;
      throw UnknownException(e.toString());
    }
  }

  @override
  Future<void> updateCategory(
    String uniqueId,
    int categoryId,
    Map<String, dynamic> categoryData,
  ) async {
    print('Updating Category ($categoryId) with Data: $categoryData');
    try {
      Object data = categoryData;
      String? imagePath = categoryData['image'];

      if (imagePath != null && File(imagePath).existsSync()) {
        final Map<String, dynamic> finalMap = Map<String, dynamic>.from(
          categoryData,
        );
        finalMap['is_active'] = finalMap['is_active'] == true ? 1 : 0;

        final formData = FormData();
        finalMap.forEach((key, value) {
          if (key != 'image') {
            formData.fields.add(MapEntry(key, value?.toString() ?? ''));
          }
        });

        formData.files.add(
          MapEntry(
            'image',
            await MultipartFile.fromFile(
              imagePath,
              filename: imagePath.split('/').last,
            ),
          ),
        );
        formData.fields.add(const MapEntry('_method', 'PUT'));
        data = formData;
      }

      final response = data is FormData
          ? await dio.post(
              '${ApiConstants.baseUrl}/api/$uniqueId/admin/menu/categories/$categoryId',
              data: data,
            )
          : await dio.put(
              '${ApiConstants.baseUrl}/api/$uniqueId/admin/menu/categories/$categoryId',
              data: data,
            );

      print('Update Category Response: ${response.data}');

      if (response.statusCode != 200) {
        throw ServerException(
          message: response.data['message'] ?? 'Failed to update category',
        );
      }
      print('Update Category SUCCESS');
    } on DioException catch (e) {
      print('Update Category ERROR: ${e.response?.data}');
      throw ServerException(
        message: e.response?.data['message'] ?? 'Network error',
        statusCode: e.response?.statusCode,
      );
    } catch (e) {
      print('Update Category UNKNOWN ERROR: $e');
      if (e is ServerException) rethrow;
      throw UnknownException(e.toString());
    }
  }

  @override
  Future<void> createOption(
    String uniqueId,
    Map<String, dynamic> optionData,
  ) async {
    print('Creating Option with Data: $optionData');
    try {
      final response = await dio.post(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/menu/options',
        data: optionData,
      );
      print('Create Option Response: ${response.data}');

      if (response.statusCode != 200 && response.statusCode != 201) {
        throw ServerException(
          message: response.data['message'] ?? 'Failed to create option',
        );
      }
      print('Create Option SUCCESS');
    } on DioException catch (e) {
      print('Create Option ERROR: ${e.response?.data}');
      throw ServerException(
        message: e.response?.data['message'] ?? 'Network error',
        statusCode: e.response?.statusCode,
      );
    } catch (e) {
      print('Create Option UNKNOWN ERROR: $e');
      if (e is ServerException) rethrow;
      throw UnknownException(e.toString());
    }
  }

  @override
  Future<void> updateOption(
    String uniqueId,
    int optionId,
    Map<String, dynamic> optionData,
  ) async {
    print('Updating Option ($optionId) with Data: $optionData');
    try {
      final response = await dio.put(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/menu/options/$optionId',
        data: optionData,
      );
      print('Update Option Response: ${response.data}');

      if (response.statusCode != 200) {
        throw ServerException(
          message: response.data['message'] ?? 'Failed to update option',
        );
      }
      print('Update Option SUCCESS');
    } on DioException catch (e) {
      print('Update Option ERROR: ${e.response?.data}');
      throw ServerException(
        message: e.response?.data['message'] ?? 'Network error',
        statusCode: e.response?.statusCode,
      );
    } catch (e) {
      print('Update Option UNKNOWN ERROR: $e');
      if (e is ServerException) rethrow;
      throw UnknownException(e.toString());
    }
  }
}
