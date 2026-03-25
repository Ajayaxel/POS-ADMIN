import 'package:dio/dio.dart';
import 'package:pos/core/error/exceptions.dart';
import 'package:pos/core/network/api_constants.dart';
import 'package:pos/features/onboarding/data/models/branch_setup_request.dart';
import 'package:pos/features/onboarding/data/models/business_setup_model.dart';
import 'package:pos/features/onboarding/data/models/business_setup_request.dart';
import 'package:pos/features/onboarding/data/models/menu_setup_model.dart';
import 'package:pos/features/onboarding/data/models/menu_item_request.dart';
import 'package:pos/features/onboarding/data/models/paginated_menu_items_model.dart';
import 'package:pos/features/onboarding/data/models/payment_gateway_model.dart';
import 'package:pos/features/onboarding/data/models/inventory_setup_request.dart';

abstract class OnboardingRemoteDataSource {
  Future<BusinessSetupModel> getBusinessSetup(String uniqueId);
  Future<void> saveBusinessSetup(String uniqueId, BusinessSetupRequest request);
  Future<void> saveBranchSetup(String uniqueId, BranchSetupRequest request);
  Future<MenuSetupModel> getMenuSetup(String uniqueId);
  Future<PaginatedMenuItemsModel> getMenuItems(String uniqueId, {int page = 1});
  Future<void> saveMenuItem(String uniqueId, MenuItemRequest request);
  Future<void> updateMenuItem(
    String uniqueId,
    int itemId,
    MenuItemRequest request,
  );
  Future<void> deleteMenuItem(String uniqueId, int itemId);
  Future<List<PaymentGatewayModel>> getPaymentGateways(String uniqueId);
  Future<void> saveInventorySetup(
    String uniqueId,
    InventorySetupRequest request,
  );
}

class OnboardingRemoteDataSourceImpl implements OnboardingRemoteDataSource {
  final Dio dio;

  OnboardingRemoteDataSourceImpl({required this.dio});

  @override
  Future<BusinessSetupModel> getBusinessSetup(String uniqueId) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/setup/business-setup',
      );

      if (response.statusCode != null &&
          response.statusCode! >= 200 &&
          response.statusCode! < 300) {
        final data = response.data;
        if (data['status'] == true) {
          return BusinessSetupModel.fromJson(data['data']);
        } else {
          throw ServerException(
            message: data['message'] ?? 'Failed to fetch setup data',
          );
        }
      } else {
        throw ServerException(
          message: 'Server error',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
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
  Future<void> saveBusinessSetup(
    String uniqueId,
    BusinessSetupRequest request,
  ) async {
    try {
      final response = await dio.post(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/setup/business-setup',
        data: request.toJson(),
      );

      if (response.statusCode != null &&
          response.statusCode! >= 200 &&
          response.statusCode! < 300) {
        final data = response.data;
        if (data['status'] != true) {
          throw ServerException(
            message: data['message'] ?? 'Failed to save setup data',
          );
        }
      } else {
        throw ServerException(
          message: 'Server error',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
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
  Future<void> saveBranchSetup(
    String uniqueId,
    BranchSetupRequest request,
  ) async {
    try {
      final response = await dio.post(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/setup/branch-setup',
        data: request.toJson(),
      );

      if (response.statusCode != null &&
          response.statusCode! >= 200 &&
          response.statusCode! < 300) {
        final data = response.data;
        if (data['status'] != true) {
          throw ServerException(
            message: data['message'] ?? 'Failed to save branch setup',
          );
        }
      } else {
        throw ServerException(
          message: 'Server error',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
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
  Future<MenuSetupModel> getMenuSetup(String uniqueId) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/menu/items/setup',
      );

      if (response.statusCode != null &&
          response.statusCode! >= 200 &&
          response.statusCode! < 300) {
        final data = response.data;
        if (data['status'] == true) {
          return MenuSetupModel.fromJson(data['data']);
        } else {
          throw ServerException(
            message: data['message'] ?? 'Failed to fetch menu setup data',
          );
        }
      } else {
        throw ServerException(
          message: 'Server error',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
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
  Future<PaginatedMenuItemsModel> getMenuItems(
    String uniqueId, {
    int page = 1,
  }) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/menu/items',
        queryParameters: {'page': page},
      );

      print("Menu Items Response: ${response.data}");

      if (response.statusCode != null &&
          response.statusCode! >= 200 &&
          response.statusCode! < 300) {
        final data = response.data;
        if (data['status'] == true) {
          return PaginatedMenuItemsModel.fromJson(data['data']);
        } else {
          throw ServerException(
            message: data['message'] ?? 'Failed to fetch menu items',
          );
        }
      } else {
        throw ServerException(
          message: 'Server error',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      print("Menu Items DioException: ${e.response?.data}");
      throw ServerException(
        message: e.response?.data['message'] ?? 'Network error',
        statusCode: e.response?.statusCode,
      );
    } catch (e) {
      print("Menu Items Unknown Error: $e");
      if (e is ServerException) rethrow;
      throw UnknownException(e.toString());
    }
  }

  @override
  Future<void> saveMenuItem(String uniqueId, MenuItemRequest request) async {
    try {
      final response = await dio.post(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/menu/items',
        data: request.toJson(),
      );

      if (response.statusCode != null &&
          response.statusCode! >= 200 &&
          response.statusCode! < 300) {
        final data = response.data;
        if (data['status'] != true) {
          throw ServerException(
            message: data['message'] ?? 'Failed to create menu item',
          );
        }
      } else {
        throw ServerException(
          message: 'Server error',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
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
  Future<void> updateMenuItem(
    String uniqueId,
    int itemId,
    MenuItemRequest request,
  ) async {
    try {
      final response = await dio.put(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/menu/items/$itemId',
        data: request.toJson(),
      );

      print("Update Menu Item Response: ${response.data}");

      if (response.statusCode != null &&
          response.statusCode! >= 200 &&
          response.statusCode! < 300) {
        final data = response.data;
        if (data['status'] != true) {
          throw ServerException(
            message: data['message'] ?? 'Failed to update menu item',
          );
        }
      } else {
        throw ServerException(
          message: 'Server error',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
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

      if (response.statusCode != null &&
          response.statusCode! >= 200 &&
          response.statusCode! < 300) {
        final data = response.data;
        if (data['status'] != true) {
          throw ServerException(
            message: data['message'] ?? 'Failed to delete menu item',
          );
        }
      } else {
        throw ServerException(
          message: 'Server error',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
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
  Future<List<PaymentGatewayModel>> getPaymentGateways(String uniqueId) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/setup/get-payments',
      );

      if (response.statusCode != null &&
          response.statusCode! >= 200 &&
          response.statusCode! < 300) {
        final data = response.data;
        if (data is Map && data['status'] == true) {
          final List<dynamic> gatewaysJson = data['data']['gateways'];
          return gatewaysJson
              .map((json) => PaymentGatewayModel.fromJson(json))
              .toList();
        } else {
          final message = (data is Map)
              ? (data['message'] ?? 'Failed to fetch payment gateways')
              : 'Invalid response from server';
          throw ServerException(message: message);
        }
      } else {
        throw ServerException(
          message: 'Server error',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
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
  Future<void> saveInventorySetup(
    String uniqueId,
    InventorySetupRequest request,
  ) async {
    try {
      print(
        "Sending Inventory Setup Request to: ${ApiConstants.baseUrl}/api/$uniqueId/admin/setup/inventory-setup",
      );
      print("Request Data: ${request.toJson()}");

      final response = await dio.patch(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/setup/inventory-setup',
        data: request.toJson(),
      );

      print("Inventory Setup API Response Status Code: ${response.statusCode}");
      print("Inventory Setup API Response Data: ${response.data}");

      if (response.statusCode != null &&
          response.statusCode! >= 200 &&
          response.statusCode! < 300) {
        final data = response.data;

        if (data is Map && data['status'] == true) {
          return;
        } else {
          final message = (data is Map)
              ? (data['message'] ?? 'Failed to update inventory setup')
              : 'Invalid response from server';
          throw ServerException(message: message);
        }
      } else {
        throw ServerException(
          message: 'Server error',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      print("Inventory Setup DioException: ${e.response?.data}");
      throw ServerException(
        message: e.response?.data['message'] ?? 'Network error',
        statusCode: e.response?.statusCode,
      );
    } catch (e) {
      print("Inventory Setup Unknown Error: $e");
      if (e is ServerException) rethrow;
      throw UnknownException(e.toString());
    }
  }
}
