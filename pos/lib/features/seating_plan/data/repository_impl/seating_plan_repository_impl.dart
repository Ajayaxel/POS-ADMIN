import 'package:pos/features/seating_plan/data/datasource/seating_plan_remote_datasource.dart';
import 'package:pos/features/seating_plan/domain/entities/seating_plan_entity.dart';
import 'package:pos/features/seating_plan/domain/entities/pos_general_data_entity.dart';
import 'package:pos/features/seating_plan/domain/entities/pos_category_item_entity.dart';
import 'package:pos/features/seating_plan/domain/entities/pos_order_list_entity.dart';
import 'package:pos/features/seating_plan/domain/repository/seating_plan_repository.dart';

class SeatingPlanRepositoryImpl implements SeatingPlanRepository {
  final SeatingPlanRemoteDataSource remoteDataSource;

  SeatingPlanRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<PosCategoryWithItemsEntity>> getPosCategoriesWithItems({
    required String uniqueId,
    required int menuId,
  }) async {
    return await remoteDataSource.getPosCategoriesWithItems(
      uniqueId: uniqueId,
      menuId: menuId,
    );
  }

  @override
  Future<PosOrderListEntity> getPosOrdersByBranch({
    required String uniqueId,
    required int branchId,
  }) async {
    return await remoteDataSource.getPosOrdersByBranch(
      uniqueId: uniqueId,
      branchId: branchId,
    );
  }

  @override
  Future<List<SeatingPlanTableEntity>> getTablesByBranch({
    required String uniqueId,
    required int branchId,
  }) async {
    return await remoteDataSource.getTablesByBranch(
      uniqueId: uniqueId,
      branchId: branchId,
    );
  }

  @override
  Future<List<SeatingPlanTableEntity>> getTables({
    required String uniqueId,
  }) async {
    return await remoteDataSource.getTables(uniqueId);
  }

  @override
  Future<List<SeatingPlanZoneEntity>> getZones({
    required String uniqueId,
  }) async {
    return await remoteDataSource.getZones(uniqueId);
  }

  @override
  Future<List<SeatingPlanFloorEntity>> getFloors({
    required String uniqueId,
  }) async {
    return await remoteDataSource.getFloors(uniqueId);
  }

  @override
  Future<void> deleteTable({
    required String uniqueId,
    required int tableId,
  }) async {
    return await remoteDataSource.deleteTable(uniqueId, tableId);
  }

  @override
  Future<void> updateTable({
    required String uniqueId,
    required int tableId,
    required Map<String, dynamic> data,
  }) async {
    return await remoteDataSource.updateTable(
      uniqueId: uniqueId,
      tableId: tableId,
      data: data,
    );
  }

  @override
  Future<SeatingPlanTableFormDataEntity> getTableFormData({
    required String uniqueId,
  }) async {
    return await remoteDataSource.getTableFormData(uniqueId);
  }

  @override
  Future<List<SeatingPlanMergeEntity>> getMerges({
    required String uniqueId,
  }) async {
    return await remoteDataSource.getMerges(uniqueId);
  }

  @override
  Future<void> deleteMerge({
    required String uniqueId,
    required int mergeId,
  }) async {
    return await remoteDataSource.deleteMerge(uniqueId, mergeId);
  }

  @override
  Future<void> createZone({
    required String uniqueId,
    required Map<String, dynamic> data,
  }) async {
    return await remoteDataSource.createZone(uniqueId: uniqueId, data: data);
  }

  @override
  Future<void> updateZone({
    required String uniqueId,
    required int zoneId,
    required Map<String, dynamic> data,
  }) async {
    return await remoteDataSource.updateZone(
      uniqueId: uniqueId,
      zoneId: zoneId,
      data: data,
    );
  }

  @override
  Future<SeatingPlanTableFormDataEntity> getZoneFormData({
    required String uniqueId,
  }) async {
    return await remoteDataSource.getZoneFormData(uniqueId);
  }

  @override
  Future<void> createFloor({
    required String uniqueId,
    required Map<String, dynamic> data,
  }) async {
    return await remoteDataSource.createFloor(uniqueId: uniqueId, data: data);
  }

  @override
  Future<void> updateFloor({
    required String uniqueId,
    required int floorId,
    required Map<String, dynamic> data,
  }) async {
    return await remoteDataSource.updateFloor(
      uniqueId: uniqueId,
      floorId: floorId,
      data: data,
    );
  }

  @override
  Future<SeatingPlanTableFormDataEntity> getFloorFormData({
    required String uniqueId,
  }) async {
    return await remoteDataSource.getFloorFormData(uniqueId);
  }

  @override
  Future<void> deleteZone({
    required String uniqueId,
    required int zoneId,
  }) async {
    return await remoteDataSource.deleteZone(uniqueId, zoneId);
  }

  @override
  Future<void> deleteFloor({
    required String uniqueId,
    required int floorId,
  }) async {
    return await remoteDataSource.deleteFloor(uniqueId, floorId);
  }

  @override
  Future<void> createTable({
    required String uniqueId,
    required Map<String, dynamic> data,
  }) async {
    return await remoteDataSource.createTable(uniqueId: uniqueId, data: data);
  }

  @override
  Future<PosGeneralDataEntity> getPosGeneralData({
    required String uniqueId,
    required int branchId,
  }) async {
    return await remoteDataSource.getPosGeneralData(
      uniqueId: uniqueId,
      branchId: branchId,
    );
  }
}
