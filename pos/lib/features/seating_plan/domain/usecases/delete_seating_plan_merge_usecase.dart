import 'package:pos/features/seating_plan/domain/repository/seating_plan_repository.dart';

class DeleteSeatingPlanMergeUseCase {
  final SeatingPlanRepository repository;

  DeleteSeatingPlanMergeUseCase({required this.repository});

  Future<void> call({required String uniqueId, required int mergeId}) async {
    return await repository.deleteMerge(uniqueId: uniqueId, mergeId: mergeId);
  }
}
