import 'package:dio/dio.dart';
import 'package:pos/core/error/exceptions.dart';
import 'package:pos/core/network/api_constants.dart';
import 'package:pos/features/branches/data/models/branch_model.dart';
import 'package:pos/features/branches/data/models/branch_form_data_model.dart';

abstract class BranchesRemoteDataSource {
  Future<List<BranchModel>> getBranches(String uniqueId);
  Future<void> deleteBranch(String uniqueId, String branchId);
  Future<BranchFormDataModel> getBranchFormData(String uniqueId);
  Future<void> createBranch(String uniqueId, Map<String, dynamic> branchData);
  Future<void> updateBranch(
    String uniqueId,
    int branchId,
    Map<String, dynamic> branchData,
  );
}

class BranchesRemoteDataSourceImpl implements BranchesRemoteDataSource {
  final Dio dio;

  BranchesRemoteDataSourceImpl({required this.dio});

  @override
  Future<List<BranchModel>> getBranches(String uniqueId) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/branches',
      );

      if (response.statusCode != null &&
          response.statusCode! >= 200 &&
          response.statusCode! < 300) {
        final data = response.data;
        if (data['status'] == true) {
          return (data['data'] as List)
              .map((json) => BranchModel.fromJson(json))
              .toList();
        } else {
          throw ServerException(
            message: data['message'] ?? 'Failed to retrieve branches',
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
  Future<void> deleteBranch(String uniqueId, String branchId) async {
    try {
      final response = await dio.delete(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/branches/$branchId',
      );

      if (response.statusCode != null &&
          response.statusCode! >= 200 &&
          response.statusCode! < 300) {
        final data = response.data;
        if (data['status'] != true) {
          throw ServerException(
            message: data['message'] ?? 'Failed to delete branch',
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
  Future<BranchFormDataModel> getBranchFormData(String uniqueId) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/branches/form-data',
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['status'] == true) {
          return BranchFormDataModel.fromJson(data['data']);
        } else {
          throw ServerException(
            message: data['message'] ?? 'Failed to retrieve form data',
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
  Future<void> createBranch(
    String uniqueId,
    Map<String, dynamic> branchData,
  ) async {
    try {
      final response = await dio.post(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/branches',
        data: branchData,
      );

      if (response.statusCode != 200 && response.statusCode != 201) {
        throw ServerException(
          message: response.data['message'] ?? 'Failed to create branch',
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
  Future<void> updateBranch(
    String uniqueId,
    int branchId,
    Map<String, dynamic> branchData,
  ) async {
    try {
      final response = await dio.put(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/branches/$branchId',
        data: branchData,
      );

      if (response.statusCode != 200) {
        throw ServerException(
          message: response.data['message'] ?? 'Failed to update branch',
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
