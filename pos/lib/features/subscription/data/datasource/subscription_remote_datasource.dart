import 'package:dio/dio.dart';
import 'package:pos/core/error/exceptions.dart';
import 'package:pos/core/network/api_constants.dart';
import 'package:pos/features/subscription/data/models/subscription_plan_model.dart';

abstract class SubscriptionRemoteDataSource {
  Future<List<SubscriptionPlanModel>> getSubscriptionPlans(String uniqueId);
}

class SubscriptionRemoteDataSourceImpl implements SubscriptionRemoteDataSource {
  final Dio dio;

  SubscriptionRemoteDataSourceImpl({required this.dio});

  @override
  Future<List<SubscriptionPlanModel>> getSubscriptionPlans(
    String uniqueId,
  ) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/setup/plans',
      );

      if (response.statusCode == 200) {
        final data = response.data;
        print("Subscription Plans Response: $data");
        if (data['status'] == true) {
          return (data['data'] as List)
              .map((p) => SubscriptionPlanModel.fromJson(p))
              .toList();
        } else {
          throw ServerException(
            message: data['message'] ?? 'Failed to load plans',
          );
        }
      } else {
        throw ServerException(
          message: 'Server error',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      print("Subscription Plans DioException: ${e.type} - ${e.message}");
      print("Response Data: ${e.response?.data}");

      String errorMessage = "Failed to load plans";

      if (e.response != null && e.response?.data != null) {
        final data = e.response?.data;
        if (data is Map) {
          errorMessage =
              data['message'] ??
              data['error'] ??
              "Server error (${e.response?.statusCode})";
        } else {
          errorMessage = "Server error (${e.response?.statusCode})";
        }
      } else if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        errorMessage = "Connection timeout. Please check your internet.";
      } else {
        errorMessage = "Network error. Please try again later.";
      }

      throw ServerException(
        message: errorMessage,
        statusCode: e.response?.statusCode,
      );
    } catch (e) {
      print("Subscription Plans Unknown Error: $e");
      throw UnknownException(e.toString());
    }
  }
}
