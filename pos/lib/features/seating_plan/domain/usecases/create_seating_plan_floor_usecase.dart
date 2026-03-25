import 'package:pos/features/seating_plan/domain/repository/seating_plan_repository.dart';

class CreateSeatingPlanFloorUseCase {
  final SeatingPlanRepository repository;

  CreateSeatingPlanFloorUseCase({required this.repository});

  Future<void> execute({
    required String uniqueId,
    required Map<String, dynamic> data,
  }) async {
    return await repository.createFloor(uniqueId: uniqueId, data: data);
  }
}
