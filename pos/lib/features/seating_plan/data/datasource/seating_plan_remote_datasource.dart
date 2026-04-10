import 'package:dio/dio.dart';
import 'package:pos/core/error/exceptions.dart';
import 'package:pos/core/network/api_constants.dart';
import 'package:pos/features/seating_plan/data/models/seating_plan_model.dart';
import 'package:pos/features/seating_plan/data/models/pos_general_data_model.dart';

import 'package:pos/features/seating_plan/data/models/pos_category_item_model.dart';
import 'package:pos/features/seating_plan/data/models/pos_order_list_model.dart';

abstract class SeatingPlanRemoteDataSource {
  Future<List<SeatingPlanTableModel>> getTables(String uniqueId);
  Future<List<SeatingPlanZoneModel>> getZones(String uniqueId);
  Future<List<SeatingPlanFloorModel>> getFloors(String uniqueId);
  Future<void> deleteTable(String uniqueId, int tableId);
  Future<void> updateTable({
    required String uniqueId,
    required int tableId,
    required Map<String, dynamic> data,
  });
  Future<SeatingPlanTableFormDataModel> getTableFormData(String uniqueId);
  Future<List<SeatingPlanMergeModel>> getMerges(String uniqueId);
  Future<void> deleteMerge(String uniqueId, int mergeId);
  Future<void> createZone({
    required String uniqueId,
    required Map<String, dynamic> data,
  });
  Future<void> updateZone({
    required String uniqueId,
    required int zoneId,
    required Map<String, dynamic> data,
  });
  Future<SeatingPlanTableFormDataModel> getZoneFormData(String uniqueId);
  Future<void> deleteZone(String uniqueId, int zoneId);
  Future<void> createFloor({
    required String uniqueId,
    required Map<String, dynamic> data,
  });
  Future<void> updateFloor({
    required String uniqueId,
    required int floorId,
    required Map<String, dynamic> data,
  });
  Future<SeatingPlanTableFormDataModel> getFloorFormData(String uniqueId);
  Future<void> deleteFloor(String uniqueId, int floorId);
  Future<void> createTable({
    required String uniqueId,
    required Map<String, dynamic> data,
  });
  Future<List<SeatingPlanTableModel>> getTablesByBranch({
    required String uniqueId,
    required int branchId,
  });
  Future<PosGeneralDataModel> getPosGeneralData({
    required String uniqueId,
    required int branchId,
  });
  Future<List<PosCategoryWithItemsModel>> getPosCategoriesWithItems({
    required String uniqueId,
    required int menuId,
  });
  Future<PosOrderListModel> getPosOrdersByBranch({
    required String uniqueId,
    required int branchId,
  });
}

class SeatingPlanRemoteDataSourceImpl implements SeatingPlanRemoteDataSource {
  final Dio dio;

  SeatingPlanRemoteDataSourceImpl({required this.dio});

  @override
  Future<void> createTable({
    required String uniqueId,
    required Map<String, dynamic> data,
  }) async {
    try {
      final response = await dio.post(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/seating-plan/tables',
        data: data,
      );

      if (response.statusCode != 200 && response.statusCode != 201) {
        throw ServerException(
          message: response.data['message'] ?? 'Failed to create table',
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
  Future<List<SeatingPlanTableModel>> getTablesByBranch({
    required String uniqueId,
    required int branchId,
  }) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/pos-view/tables-by-branch',
        queryParameters: {'branch_id': branchId},
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['status'] == true) {
          return (data['data'] as List)
              .map((item) => SeatingPlanTableModel.fromJson(item))
              .toList();
        } else {
          throw ServerException(
            message: data['message'] ?? 'Failed to fetch branch tables',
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
  Future<List<SeatingPlanTableModel>> getTables(String uniqueId) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/seating-plan/tables',
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['status'] == true) {
          return (data['data'] as List)
              .map((item) => SeatingPlanTableModel.fromJson(item))
              .toList();
        } else {
          throw ServerException(
            message: data['message'] ?? 'Failed to fetch tables',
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
  Future<List<SeatingPlanZoneModel>> getZones(String uniqueId) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/seating-plan/zones',
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['status'] == true) {
          return (data['data'] as List)
              .map((item) => SeatingPlanZoneModel.fromJson(item))
              .toList();
        } else {
          throw ServerException(
            message: data['message'] ?? 'Failed to fetch zones',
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
  Future<List<SeatingPlanFloorModel>> getFloors(String uniqueId) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/seating-plan/floors',
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['status'] == true) {
          return (data['data'] as List)
              .map((item) => SeatingPlanFloorModel.fromJson(item))
              .toList();
        } else {
          throw ServerException(
            message: data['message'] ?? 'Failed to fetch floors',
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
  Future<void> deleteTable(String uniqueId, int tableId) async {
    try {
      final response = await dio.delete(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/seating-plan/tables/$tableId',
      );

      if (response.statusCode != 200 || response.data['status'] != true) {
        throw ServerException(
          message: response.data['message'] ?? 'Failed to delete table',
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
  Future<void> updateTable({
    required String uniqueId,
    required int tableId,
    required Map<String, dynamic> data,
  }) async {
    try {
      final response = await dio.put(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/seating-plan/tables/$tableId',
        data: data,
      );

      if (response.statusCode != 200 || response.data['status'] != true) {
        throw ServerException(
          message: response.data['message'] ?? 'Failed to update table',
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
  Future<SeatingPlanTableFormDataModel> getTableFormData(
    String uniqueId,
  ) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/seating-plan/tables/form-data',
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['status'] == true) {
          return SeatingPlanTableFormDataModel.fromJson(data['data']);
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
  Future<List<SeatingPlanMergeModel>> getMerges(String uniqueId) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/seating-plan/merges',
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['status'] == true) {
          return (data['data'] as List)
              .map((item) => SeatingPlanMergeModel.fromJson(item))
              .toList();
        } else {
          throw ServerException(
            message: data['message'] ?? 'Failed to fetch merges',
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
  Future<void> deleteMerge(String uniqueId, int mergeId) async {
    try {
      final response = await dio.delete(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/seating-plan/merges/$mergeId',
      );

      if (response.statusCode != 200) {
        throw ServerException(
          message: response.data['message'] ?? 'Failed to delete merge',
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
  Future<void> createZone({
    required String uniqueId,
    required Map<String, dynamic> data,
  }) async {
    try {
      final response = await dio.post(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/seating-plan/zones',
        data: data,
      );

      if (response.statusCode != 200 && response.statusCode != 201) {
        throw ServerException(
          message: response.data['message'] ?? 'Failed to create zone',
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
  Future<void> updateZone({
    required String uniqueId,
    required int zoneId,
    required Map<String, dynamic> data,
  }) async {
    try {
      final response = await dio.put(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/seating-plan/zones/$zoneId',
        data: data,
      );

      if (response.statusCode != 200) {
        throw ServerException(
          message: response.data['message'] ?? 'Failed to update zone',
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
  Future<SeatingPlanTableFormDataModel> getZoneFormData(String uniqueId) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/seating-plan/zones/form-data',
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['status'] == true) {
          return SeatingPlanTableFormDataModel.fromJson(data['data']);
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
  Future<void> deleteZone(String uniqueId, int zoneId) async {
    try {
      final response = await dio.delete(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/seating-plan/zones/$zoneId',
      );

      if (response.statusCode != 200 || response.data['status'] != true) {
        throw ServerException(
          message: response.data['message'] ?? 'Failed to delete zone',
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
  Future<void> createFloor({
    required String uniqueId,
    required Map<String, dynamic> data,
  }) async {
    try {
      final response = await dio.post(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/seating-plan/floors',
        data: data,
      );

      if (response.statusCode != 200 && response.statusCode != 201) {
        throw ServerException(
          message: response.data['message'] ?? 'Failed to create floor',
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
  Future<void> updateFloor({
    required String uniqueId,
    required int floorId,
    required Map<String, dynamic> data,
  }) async {
    try {
      final response = await dio.put(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/seating-plan/floors/$floorId',
        data: data,
      );

      if (response.statusCode != 200) {
        throw ServerException(
          message: response.data['message'] ?? 'Failed to update floor',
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
  Future<SeatingPlanTableFormDataModel> getFloorFormData(
    String uniqueId,
  ) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/seating-plan/floors/form-data',
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['status'] == true) {
          return SeatingPlanTableFormDataModel.fromJson(data['data']);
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
  Future<void> deleteFloor(String uniqueId, int floorId) async {
    try {
      final response = await dio.delete(
        '${ApiConstants.baseUrl}/api/$uniqueId/admin/seating-plan/floors/$floorId',
      );

      if (response.statusCode != 200 || response.data['status'] != true) {
        throw ServerException(
          message: response.data['message'] ?? 'Failed to delete floor',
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
  Future<PosGeneralDataModel> getPosGeneralData({
    required String uniqueId,
    required int branchId,
  }) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}/api/$uniqueId${ApiConstants.posGeneralData}',
        queryParameters: {'branch_id': branchId},
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['status'] == true) {
          return PosGeneralDataModel.fromJson(data['data']);
        } else {
          throw ServerException(
            message: data['message'] ?? 'Failed to fetch general data',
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
  Future<List<PosCategoryWithItemsModel>> getPosCategoriesWithItems({
    required String uniqueId,
    required int menuId,
  }) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}/api/$uniqueId${ApiConstants.posCategoriesWithItems}',
        queryParameters: {'menu_id': menuId},
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['status'] == true) {
          return (data['data'] as List)
              .map((item) => PosCategoryWithItemsModel.fromJson(item))
              .toList();
        } else {
          throw ServerException(
            message: data['message'] ?? 'Failed to fetch categories with items',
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
  Future<PosOrderListModel> getPosOrdersByBranch({
    required String uniqueId,
    required int branchId,
  }) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}/api/$uniqueId${ApiConstants.posOrdersByBranch}',
        queryParameters: {'branch_id': branchId},
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['status'] == true) {
          return PosOrderListModel.fromJson(data['data']);
        } else {
          throw ServerException(
            message: data['message'] ?? 'Failed to fetch orders by branch',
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
