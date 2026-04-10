import 'package:pos/features/seating_plan/domain/entities/pos_order_list_entity.dart';
import 'package:pos/features/seating_plan/domain/repository/seating_plan_repository.dart';

class GetPosOrdersByBranchUseCase {
  final SeatingPlanRepository repository;

  GetPosOrdersByBranchUseCase({required this.repository});

  Future<PosOrderListEntity> call({
    required String uniqueId,
    required int branchId,
  }) async {
    return await repository.getPosOrdersByBranch(
      uniqueId: uniqueId,
      branchId: branchId,
    );
  }
}
