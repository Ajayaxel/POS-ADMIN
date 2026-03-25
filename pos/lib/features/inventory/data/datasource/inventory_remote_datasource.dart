import 'package:dio/dio.dart';
import 'package:pos/core/error/exceptions.dart';
import 'package:pos/core/network/api_constants.dart';
import 'package:pos/features/inventory/data/models/unit_model.dart';
import 'package:pos/features/inventory/data/models/supplier_model.dart';
import 'package:pos/features/inventory/data/models/ingredient_model.dart';
import 'package:pos/features/inventory/data/models/purchase_model.dart';
import 'package:pos/features/inventory/data/models/unit_form_data_model.dart';
import 'package:pos/features/inventory/data/models/supplier_form_data_model.dart';
import 'package:pos/features/inventory/data/models/ingredient_form_data_model.dart';
import 'package:pos/features/inventory/data/models/purchase_form_data_model.dart';

abstract class InventoryRemoteDataSource {
  Future<List<UnitModel>> getUnits(String uniqueId);
  Future<List<SupplierModel>> getSuppliers(String uniqueId);
  Future<List<IngredientModel>> getIngredients(String uniqueId);
  Future<List<PurchaseModel>> getPurchases(String uniqueId);
  Future<void> deletePurchase(String uniqueId, int purchaseId);
  Future<void> deleteIngredient(String uniqueId, int ingredientId);
  Future<void> deleteSupplier(String uniqueId, int supplierId);
  Future<void> deleteUnit(String uniqueId, int unitId);
  Future<void> addUnit(String uniqueId, UnitModel unit);
  Future<void> addSupplier(String uniqueId, SupplierModel supplier);
  Future<void> addIngredient(String uniqueId, IngredientModel ingredient);
  Future<void> addPurchase(String uniqueId, PurchaseModel purchase);
  Future<void> updatePurchase(String uniqueId, PurchaseModel purchase);
  Future<void> updateIngredient(String uniqueId, IngredientModel ingredient);
  Future<void> updateUnit(String uniqueId, UnitModel unit);
  Future<void> updateSupplier(String uniqueId, SupplierModel supplier);
  Future<UnitFormDataModel> getUnitFormData(String uniqueId);
  Future<SupplierFormDataModel> getSupplierFormData(String uniqueId);
  Future<IngredientFormDataModel> getIngredientFormData(String uniqueId);
  Future<PurchaseFormDataModel> getPurchaseFormData(String uniqueId);
}

class InventoryRemoteDataSourceImpl implements InventoryRemoteDataSource {
  final Dio dio;

  InventoryRemoteDataSourceImpl({required this.dio});

  @override
  Future<List<SupplierModel>> getSuppliers(String uniqueId) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/inventory/suppliers',
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['status'] == true) {
          return (data['data'] as List)
              .map((item) => SupplierModel.fromJson(item))
              .toList();
        } else {
          throw ServerException(
            message: data['message'] ?? 'Failed to fetch suppliers',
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
  Future<List<UnitModel>> getUnits(String uniqueId) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/inventory/units',
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['status'] == true) {
          return (data['data'] as List)
              .map((item) => UnitModel.fromJson(item))
              .toList();
        } else {
          throw ServerException(
            message: data['message'] ?? 'Failed to fetch units',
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
  Future<List<IngredientModel>> getIngredients(String uniqueId) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/inventory/ingredients',
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['status'] == true) {
          return (data['data'] as List)
              .map((item) => IngredientModel.fromJson(item))
              .toList();
        } else {
          throw ServerException(
            message: data['message'] ?? 'Failed to fetch ingredients',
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
  Future<List<PurchaseModel>> getPurchases(String uniqueId) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/inventory/purchases',
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['status'] == true) {
          return (data['data'] as List)
              .map((item) => PurchaseModel.fromJson(item))
              .toList();
        } else {
          throw ServerException(
            message: data['message'] ?? 'Failed to fetch purchases',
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
  Future<void> deletePurchase(String uniqueId, int purchaseId) async {
    try {
      final response = await dio.delete(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/inventory/purchases/$purchaseId',
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['status'] != true) {
          throw ServerException(
            message: data['message'] ?? 'Failed to delete purchase',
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
  Future<void> deleteIngredient(String uniqueId, int ingredientId) async {
    try {
      final response = await dio.delete(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/inventory/ingredients/$ingredientId',
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['status'] != true) {
          throw ServerException(
            message: data['message'] ?? 'Failed to delete ingredient',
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
  Future<void> deleteSupplier(String uniqueId, int supplierId) async {
    try {
      final response = await dio.delete(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/inventory/suppliers/$supplierId',
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['status'] != true) {
          throw ServerException(
            message: data['message'] ?? 'Failed to delete supplier',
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
  Future<void> deleteUnit(String uniqueId, int unitId) async {
    try {
      final response = await dio.delete(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/inventory/units/$unitId',
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['status'] != true) {
          throw ServerException(
            message: data['message'] ?? 'Failed to delete unit',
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
  Future<void> addUnit(String uniqueId, UnitModel unit) async {
    try {
      final response = await dio.post(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/inventory/units',
        data: unit.toJson(),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = response.data;
        if (data['status'] != true) {
          throw ServerException(
            message: data['message'] ?? 'Failed to add unit',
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
  Future<void> addSupplier(String uniqueId, SupplierModel supplier) async {
    try {
      final response = await dio.post(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/inventory/suppliers',
        data: supplier.toJson(),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = response.data;
        if (data['status'] != true) {
          throw ServerException(
            message: data['message'] ?? 'Failed to add supplier',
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
  Future<void> addIngredient(
    String uniqueId,
    IngredientModel ingredient,
  ) async {
    try {
      final response = await dio.post(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/inventory/ingredients',
        data: ingredient.toJson(),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = response.data;
        print('Add Ingredient Response: $data');
        if (data['status'] != true) {
          throw ServerException(
            message: data['message'] ?? 'Failed to add ingredient',
          );
        }
      } else {
        throw ServerException(
          message: 'Server error',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      print('Add Ingredient Error: ${e.response?.data}');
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
  Future<void> addPurchase(String uniqueId, PurchaseModel purchase) async {
    try {
      final response = await dio.post(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/inventory/purchases',
        data: purchase.toJson(),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = response.data;
        print('Add Purchase Response: $data');
        if (data['status'] != true) {
          throw ServerException(
            message: data['message'] ?? 'Failed to add purchase',
          );
        }
      } else {
        throw ServerException(
          message: 'Server error',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      print('Add Purchase Error: ${e.response?.data}');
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
  Future<UnitFormDataModel> getUnitFormData(String uniqueId) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/inventory/units/form-data',
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['status'] == true) {
          return UnitFormDataModel.fromJson(data['data']);
        } else {
          throw ServerException(
            message: data['message'] ?? 'Failed to fetch unit form data',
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
  Future<SupplierFormDataModel> getSupplierFormData(String uniqueId) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/inventory/suppliers/form-data',
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['status'] == true) {
          return SupplierFormDataModel.fromJson(data['data']);
        } else {
          throw ServerException(
            message: data['message'] ?? 'Failed to fetch supplier form data',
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
  Future<IngredientFormDataModel> getIngredientFormData(String uniqueId) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/inventory/ingredients/form-data',
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['status'] == true) {
          return IngredientFormDataModel.fromJson(data['data']);
        } else {
          throw ServerException(
            message: data['message'] ?? 'Failed to fetch ingredient form data',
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
  Future<PurchaseFormDataModel> getPurchaseFormData(String uniqueId) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/inventory/purchases/form-data',
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['status'] == true) {
          return PurchaseFormDataModel.fromJson(data['data']);
        } else {
          throw ServerException(
            message: data['message'] ?? 'Failed to fetch purchase form data',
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
  Future<void> updatePurchase(String uniqueId, PurchaseModel purchase) async {
    try {
      final response = await dio.put(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/inventory/purchases/${purchase.id}',
        data: purchase.toJson(),
      );

      print('Purchase Update Response: ${response.data}');

      if (response.statusCode != 200) {
        final data = response.data;
        throw ServerException(
          message: data['message'] ?? 'Failed to update purchase',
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
  Future<void> updateIngredient(
    String uniqueId,
    IngredientModel ingredient,
  ) async {
    try {
      final response = await dio.post(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/inventory/ingredients/${ingredient.id}',
        data: {
          '_method': 'PUT',
          'name': ingredient.name,
          'unit_id': ingredient.unitId,
          'purchase_price': ingredient.purchasePrice,
          'alert_quantity': ingredient.alertQuantity,
          'branches': ingredient.branchId,
          'is_active': (ingredient.isActive ?? true) ? 1 : 0,
        },
      );

      print('Ingredient Update Response: ${response.data}');

      if (response.statusCode != 200) {
        final data = response.data;
        throw ServerException(
          message: data['message'] ?? 'Failed to update ingredient',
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
  Future<void> updateUnit(String uniqueId, UnitModel unit) async {
    try {
      final response = await dio.post(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/inventory/units/${unit.id}',
        data: {
          '_method': 'PUT',
          'name': unit.name,
          'short_name': unit.shortName,
          'precision': unit.precision,
          'type': unit.type,
          'is_active': unit.isActive ? 1 : 0,
        },
      );

      print('Unit Update Response: ${response.data}');

      if (response.statusCode != 200) {
        final data = response.data;
        throw ServerException(
          message: data['message'] ?? 'Failed to update unit',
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
  Future<void> updateSupplier(String uniqueId, SupplierModel supplier) async {
    try {
      final response = await dio.post(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/inventory/suppliers/${supplier.id}',
        data: {
          '_method': 'PUT',
          'name': supplier.name,
          'branch_id': supplier.branchId,
          'email': supplier.email,
          'phone': supplier.phone,
          'address': supplier.address,
        },
      );

      print('Supplier Update Response: ${response.data}');

      if (response.statusCode != 200) {
        final data = response.data;
        throw ServerException(
          message: data['message'] ?? 'Failed to update supplier',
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
}
