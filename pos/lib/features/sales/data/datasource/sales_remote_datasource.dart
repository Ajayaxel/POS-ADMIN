import 'package:dio/dio.dart';
import 'package:pos/core/error/exceptions.dart';
import 'package:pos/core/network/api_constants.dart';
import 'package:pos/features/sales/data/models/order_model.dart';

abstract class SalesRemoteDataSource {
  Future<PaginatedOrdersModel> getOrders(
    String uniqueId, {
    required int branchId,
    int page = 1,
  });
  Future<List<BranchModel>> getBranches(String uniqueId);
}

class SalesRemoteDataSourceImpl implements SalesRemoteDataSource {
  final Dio dio;

  SalesRemoteDataSourceImpl({required this.dio});

  @override
  Future<List<BranchModel>> getBranches(String uniqueId) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/branches',
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['status'] == true) {
          return (data['data'] as List)
              .map((b) => BranchModel.fromJson(b))
              .toList();
        } else {
          throw ServerException(
            message: data['message'] ?? 'Failed to fetch branches',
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
  Future<PaginatedOrdersModel> getOrders(
    String uniqueId, {
    required int branchId,
    int page = 1,
  }) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/orders',
        queryParameters: {'branch_id': branchId, 'page': page},
      );

      if (response.statusCode != null &&
          response.statusCode! >= 200 &&
          response.statusCode! < 300) {
        final data = response.data;
        if (data['status'] == true) {
          return PaginatedOrdersModel.fromJson(data['data']);
        } else {
          throw ServerException(
            message: data['message'] ?? 'Failed to fetch orders',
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
