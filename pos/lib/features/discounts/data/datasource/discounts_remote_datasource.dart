import 'package:dio/dio.dart';
import 'package:pos/core/error/exceptions.dart';
import 'package:pos/core/network/api_constants.dart';
import 'package:pos/features/discounts/data/models/discount_form_data_model.dart';
import 'package:pos/features/discounts/data/models/discount_model.dart';

abstract class DiscountsRemoteDataSource {
  Future<List<DiscountModel>> getDiscounts(String uniqueId);
  Future<void> deleteDiscount(String uniqueId, int discountId);
  Future<void> updateDiscount(
    String uniqueId,
    int discountId,
    Map<String, dynamic> body,
  );
  Future<void> createDiscount(String uniqueId, Map<String, dynamic> body);
  Future<DiscountFormDataModel> getDiscountFormData(String uniqueId);
}

class DiscountsRemoteDataSourceImpl implements DiscountsRemoteDataSource {
  final Dio dio;

  DiscountsRemoteDataSourceImpl({required this.dio});

  @override
  Future<List<DiscountModel>> getDiscounts(String uniqueId) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/discounts',
      );

      if (response.statusCode != null &&
          response.statusCode! >= 200 &&
          response.statusCode! < 300) {
        final data = response.data;
        if (data['status'] == true) {
          return (data['data'] as List)
              .map((json) => DiscountModel.fromJson(json))
              .toList();
        } else {
          throw ServerException(
            message: data['message'] ?? 'Failed to retrieve discounts',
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
  Future<void> deleteDiscount(String uniqueId, int discountId) async {
    try {
      final response = await dio.delete(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/discounts/$discountId',
      );

      if (response.statusCode == null ||
          response.statusCode! < 200 ||
          response.statusCode! >= 300) {
        throw ServerException(
          message: response.data['message'] ?? 'Failed to delete discount',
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
  Future<void> updateDiscount(
    String uniqueId,
    int discountId,
    Map<String, dynamic> body,
  ) async {
    try {
      final response = await dio.put(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/discounts/$discountId',
        data: body,
      );

      if (response.statusCode == null ||
          response.statusCode! < 200 ||
          response.statusCode! >= 300) {
        print('Edit Discount FAILED: ${response.data['message']}');
        throw ServerException(
          message: response.data['message'] ?? 'Failed to update discount',
          statusCode: response.statusCode,
        );
      }
      print(
        'Edit Discount SUCCESS: ${response.data['message'] ?? 'Discount updated successfully'}',
      );
    } on DioException catch (e) {
      print(
        'Edit Discount FAILED (DioException): ${e.response?.data['message'] ?? e.message}',
      );
      throw ServerException(
        message: e.response?.data['message'] ?? 'Network error',
        statusCode: e.response?.statusCode,
      );
    } catch (e) {
      if (e is ServerException) rethrow;
      print('Edit Discount FAILED (Unknown Error): $e');
      throw UnknownException(e.toString());
    }
  }

  @override
  Future<void> createDiscount(
    String uniqueId,
    Map<String, dynamic> body,
  ) async {
    try {
      final response = await dio.post(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/discounts',
        data: body,
      );

      if (response.statusCode == null ||
          response.statusCode! < 200 ||
          response.statusCode! >= 300) {
        throw ServerException(
          message: response.data['message'] ?? 'Failed to create discount',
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
  Future<DiscountFormDataModel> getDiscountFormData(String uniqueId) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/discounts/form-data',
      );

      if (response.statusCode != null &&
          response.statusCode! >= 200 &&
          response.statusCode! < 300) {
        final data = response.data;
        if (data['status'] == true) {
          return DiscountFormDataModel.fromJson(data['data']);
        } else {
          throw ServerException(
            message: data['message'] ?? 'Failed to retrieve discount form data',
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
}
