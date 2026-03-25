import 'package:dio/dio.dart';
import 'package:pos/core/error/exceptions.dart';
import 'package:pos/core/network/api_constants.dart';
import '../models/register_model.dart';
import '../models/register_form_data_model.dart';
import '../models/session_model.dart';
import '../../domain/entities/session_entity.dart';
import '../models/cash_movement_model.dart';
import '../models/session_detail_model.dart';

abstract class PosRemoteDataSource {
  Future<List<RegisterModel>> getRegisters(String uniqueId);
  Future<RegisterFormDataModel> getRegisterFormData(String uniqueId);
  Future<void> createRegister(String uniqueId, Map<String, dynamic> data);
  Future<void> updateRegister(
    String uniqueId,
    int registerId,
    Map<String, dynamic> data,
  );
  Future<void> deleteRegister(String uniqueId, int registerId);

  Future<List<SessionEntity>> getSessions(String uniqueId);
  Future<void> createSession(String uniqueId, Map<String, dynamic> data);
  Future<void> closeSession(
    String uniqueId,
    int sessionId,
    Map<String, dynamic> data,
  );

  Future<List<CashMovementModel>> getCashMovements(String uniqueId);
  Future<SessionDetailModel> getSessionDetails(String uniqueId, int sessionId);
}

class PosRemoteDataSourceImpl implements PosRemoteDataSource {
  final Dio dio;

  PosRemoteDataSourceImpl({required this.dio});

  @override
  Future<List<RegisterModel>> getRegisters(String uniqueId) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/pos/register',
      );

      if (response.statusCode != null &&
          response.statusCode! >= 200 &&
          response.statusCode! < 300) {
        final data = response.data;
        if (data['status'] == true) {
          return (data['data'] as List)
              .map((json) => RegisterModel.fromJson(json))
              .toList();
        } else {
          throw ServerException(
            message: data['message'] ?? 'Failed to retrieve registers',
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
  Future<RegisterFormDataModel> getRegisterFormData(String uniqueId) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/pos/register/form-data',
      );

      if (response.statusCode != null &&
          response.statusCode! >= 200 &&
          response.statusCode! < 300) {
        final data = response.data;
        if (data['status'] == true) {
          return RegisterFormDataModel.fromJson(data['data']);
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
  Future<void> createRegister(
    String uniqueId,
    Map<String, dynamic> data,
  ) async {
    try {
      final response = await dio.post(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/pos/register',
        data: data,
      );

      if (response.statusCode != null &&
          response.statusCode! >= 200 &&
          response.statusCode! < 300) {
        final responseData = response.data;
        if (responseData['status'] != true) {
          throw ServerException(
            message: responseData['message'] ?? 'Failed to create register',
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
  Future<void> updateRegister(
    String uniqueId,
    int registerId,
    Map<String, dynamic> data,
  ) async {
    try {
      final response = await dio.put(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/pos/register/$registerId',
        data: data,
      );

      if (response.statusCode != null &&
          response.statusCode! >= 200 &&
          response.statusCode! < 300) {
        final responseData = response.data;
        if (responseData['status'] != true) {
          throw ServerException(
            message: responseData['message'] ?? 'Failed to update register',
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
  Future<void> deleteRegister(String uniqueId, int registerId) async {
    try {
      final response = await dio.delete(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/pos/register/$registerId',
      );

      if (response.statusCode != null &&
          response.statusCode! >= 200 &&
          response.statusCode! < 300) {
        final data = response.data;
        if (data['status'] != true) {
          throw ServerException(
            message: data['message'] ?? 'Failed to delete register',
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
  Future<List<SessionEntity>> getSessions(String uniqueId) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/pos/sessions',
      );

      if (response.statusCode != null &&
          response.statusCode! >= 200 &&
          response.statusCode! < 300) {
        final data = response.data;
        if (data['status'] == true) {
          return (data['data'] as List)
              .map((json) => SessionModel.fromJson(json))
              .toList();
        } else {
          throw ServerException(
            message: data['message'] ?? 'Failed to retrieve sessions',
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
  Future<void> createSession(String uniqueId, Map<String, dynamic> data) async {
    try {
      final response = await dio.post(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/pos/sessions',
        data: data,
      );

      if (response.statusCode != null &&
          response.statusCode! >= 200 &&
          response.statusCode! < 300) {
        final responseData = response.data;
        if (responseData['status'] != true) {
          throw ServerException(
            message: responseData['message'] ?? 'Failed to create session',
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
  Future<void> closeSession(
    String uniqueId,
    int sessionId,
    Map<String, dynamic> data,
  ) async {
    try {
      final response = await dio.put(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/pos/sessions/$sessionId',
        data: data,
      );

      if (response.statusCode != null &&
          response.statusCode! >= 200 &&
          response.statusCode! < 300) {
        final responseData = response.data;
        if (responseData['status'] != true) {
          throw ServerException(
            message: responseData['message'] ?? 'Failed to close session',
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
  Future<List<CashMovementModel>> getCashMovements(String uniqueId) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/pos/cash-movement',
      );

      if (response.statusCode != null &&
          response.statusCode! >= 200 &&
          response.statusCode! < 300) {
        final data = response.data;
        if (data['status'] == true) {
          return (data['data'] as List)
              .map((json) => CashMovementModel.fromJson(json))
              .toList();
        } else {
          throw ServerException(
            message: data['message'] ?? 'Failed to retrieve cash movements',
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
  Future<SessionDetailModel> getSessionDetails(
    String uniqueId,
    int sessionId,
  ) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/pos/sessions/$sessionId',
      );

      if (response.statusCode != null &&
          response.statusCode! >= 200 &&
          response.statusCode! < 300) {
        final data = response.data;
        if (data['status'] == true) {
          return SessionDetailModel.fromJson(data['data']);
        } else {
          throw ServerException(
            message: data['message'] ?? 'Failed to retrieve session details',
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
