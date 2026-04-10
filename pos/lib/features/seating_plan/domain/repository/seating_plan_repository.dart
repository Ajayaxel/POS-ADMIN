import 'package:pos/features/seating_plan/domain/entities/seating_plan_entity.dart';
import 'package:pos/features/seating_plan/domain/entities/pos_general_data_entity.dart';
import 'package:pos/features/seating_plan/domain/entities/pos_category_item_entity.dart';
import 'package:pos/features/seating_plan/domain/entities/pos_order_list_entity.dart';

abstract class SeatingPlanRepository {
  Future<List<SeatingPlanTableEntity>> getTables({required String uniqueId});
  Future<List<SeatingPlanZoneEntity>> getZones({required String uniqueId});
  Future<List<SeatingPlanFloorEntity>> getFloors({required String uniqueId});
  Future<void> deleteTable({required String uniqueId, required int tableId});
  Future<void> updateTable({
    required String uniqueId,
    required int tableId,
    required Map<String, dynamic> data,
  });
  Future<SeatingPlanTableFormDataEntity> getTableFormData({
    required String uniqueId,
  });
  Future<List<SeatingPlanMergeEntity>> getMerges({required String uniqueId});
  Future<void> deleteMerge({required String uniqueId, required int mergeId});
  Future<void> createZone({
    required String uniqueId,
    required Map<String, dynamic> data,
  });
  Future<void> updateZone({
    required String uniqueId,
    required int zoneId,
    required Map<String, dynamic> data,
  });
  Future<SeatingPlanTableFormDataEntity> getZoneFormData({
    required String uniqueId,
  });
  Future<void> deleteZone({required String uniqueId, required int zoneId});
  Future<void> createFloor({
    required String uniqueId,
    required Map<String, dynamic> data,
  });
  Future<void> updateFloor({
    required String uniqueId,
    required int floorId,
    required Map<String, dynamic> data,
  });
  Future<SeatingPlanTableFormDataEntity> getFloorFormData({
    required String uniqueId,
  });
  Future<void> deleteFloor({required String uniqueId, required int floorId});
  Future<void> createTable({
    required String uniqueId,
    required Map<String, dynamic> data,
  });
  Future<List<SeatingPlanTableEntity>> getTablesByBranch({
    required String uniqueId,
    required int branchId,
  });
  Future<PosGeneralDataEntity> getPosGeneralData({
    required String uniqueId,
    required int branchId,
  });
  Future<List<PosCategoryWithItemsEntity>> getPosCategoriesWithItems({
    required String uniqueId,
    required int menuId,
  });
  Future<PosOrderListEntity> getPosOrdersByBranch({
    required String uniqueId,
    required int branchId,
  });
}
