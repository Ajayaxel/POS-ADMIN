import 'package:pos/features/seating_plan/domain/entities/seating_plan_entity.dart';
import 'package:pos/features/seating_plan/domain/repository/seating_plan_repository.dart';

class GetSeatingPlanTablesByBranchUseCase {
  final SeatingPlanRepository repository;

  GetSeatingPlanTablesByBranchUseCase(this.repository);

  Future<List<SeatingPlanTableEntity>> execute({
    required String uniqueId,
    required int branchId,
  }) async {
    return await repository.getTablesByBranch(
      uniqueId: uniqueId,
      branchId: branchId,
    );
  }
}
