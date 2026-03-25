import 'package:pos/features/seating_plan/domain/entities/seating_plan_entity.dart';
import 'package:pos/features/seating_plan/domain/repository/seating_plan_repository.dart';

class GetSeatingPlanMergesUseCase {
  final SeatingPlanRepository repository;

  GetSeatingPlanMergesUseCase({required this.repository});

  Future<List<SeatingPlanMergeEntity>> call({required String uniqueId}) async {
    return await repository.getMerges(uniqueId: uniqueId);
  }
}
