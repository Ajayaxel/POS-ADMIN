import 'package:pos/features/seating_plan/domain/entities/seating_plan_entity.dart';
import 'package:pos/features/seating_plan/domain/repository/seating_plan_repository.dart';

class GetSeatingPlanTablesUseCase {
  final SeatingPlanRepository repository;

  GetSeatingPlanTablesUseCase(this.repository);

  Future<List<SeatingPlanTableEntity>> execute({
    required String uniqueId,
  }) async {
    return await repository.getTables(uniqueId: uniqueId);
  }
}
