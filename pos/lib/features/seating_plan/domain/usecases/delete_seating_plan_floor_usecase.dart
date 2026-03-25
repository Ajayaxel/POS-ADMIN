import 'package:pos/features/seating_plan/domain/repository/seating_plan_repository.dart';

class DeleteSeatingPlanFloorUseCase {
  final SeatingPlanRepository repository;

  DeleteSeatingPlanFloorUseCase({required this.repository});

  Future<void> call({required String uniqueId, required int floorId}) async {
    return await repository.deleteFloor(uniqueId: uniqueId, floorId: floorId);
  }
}
