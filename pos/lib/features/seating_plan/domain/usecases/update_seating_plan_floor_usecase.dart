import 'package:pos/features/seating_plan/domain/repository/seating_plan_repository.dart';

class UpdateSeatingPlanFloorUseCase {
  final SeatingPlanRepository repository;

  UpdateSeatingPlanFloorUseCase({required this.repository});

  Future<void> execute({
    required String uniqueId,
    required int floorId,
    required Map<String, dynamic> data,
  }) async {
    return await repository.updateFloor(
      uniqueId: uniqueId,
      floorId: floorId,
      data: data,
    );
  }
}
