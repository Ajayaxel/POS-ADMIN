import 'package:dio/dio.dart';
import 'package:pos/core/error/exceptions.dart';
import 'package:pos/core/network/api_constants.dart';
import 'package:pos/features/auth/data/models/organization_model.dart';
import 'package:pos/features/auth/data/models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<OrganizationModel> findOrganization(String uniqueId);
  Future<UserModel> login({
    required String uniqueId,
    required String email,
    required String password,
  });
  Future<void> logout(String uniqueId);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Dio dio;

  AuthRemoteDataSourceImpl({required this.dio});

  @override
  Future<OrganizationModel> findOrganization(String uniqueId) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}/api/find-organization',
        queryParameters: {'unique_id': uniqueId},
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['success'] == true) {
          return OrganizationModel.fromJson(data['data']);
        } else {
          throw ServerException(
            message: data['message'] ?? 'Failed to find organization',
          );
        }
      } else {
        throw ServerException(
          message: 'Server error',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      String errorMessage = "Server error occurred";

      if (e.response != null && e.response?.data != null) {
        final data = e.response?.data;
        if (data is Map && data.containsKey('message')) {
          errorMessage = data['message'];
        } else if (data is Map && data.containsKey('error')) {
          errorMessage = data['error'];
        } else if (e.response?.statusCode == 404) {
          errorMessage = "Organization not found. Please check your Store ID.";
        }
      } else {
        if (e.type == DioExceptionType.connectionTimeout) {
          errorMessage = "Connection timeout. Please check your internet.";
        } else {
          errorMessage = "Network error. Please try again later.";
        }
      }

      throw ServerException(
        message: errorMessage,
        statusCode: e.response?.statusCode,
      );
    } catch (e) {
      throw UnknownException(e.toString());
    }
  }

  @override
  Future<UserModel> login({
    required String uniqueId,
    required String email,
    required String password,
  }) async {
    try {
      final response = await dio.post(
        '${ApiConstants.baseUrl}/api/$uniqueId/login',
        data: FormData.fromMap({'email': email, 'password': password}),
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['success'] == true) {
          return UserModel.fromJson(data);
        } else {
          throw ServerException(message: data['message'] ?? 'Login failed');
        }
      } else {
        throw ServerException(
          message: 'Server error',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      String errorMessage = "Login failed";

      if (e.response != null && e.response?.data != null) {
        final data = e.response?.data;
        if (data is Map && data.containsKey('message')) {
          errorMessage = data['message'];
        } else if (data is Map && data.containsKey('error')) {
          errorMessage = data['error'];
        }
      } else {
        errorMessage = "Network error. Please try again later.";
      }

      throw ServerException(
        message: errorMessage,
        statusCode: e.response?.statusCode,
      );
    } catch (e) {
      throw UnknownException(e.toString());
    }
  }

  @override
  Future<void> logout(String uniqueId) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}/api/$uniqueId/logout',
      );

      if (response.statusCode != 200) {
        throw ServerException(
          message: 'Logout failed',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      throw ServerException(
        message: e.response?.data?['message'] ?? "Logout failed",
        statusCode: e.response?.statusCode,
      );
    } catch (e) {
      throw UnknownException(e.toString());
    }
  }
}
