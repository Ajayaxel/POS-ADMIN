import 'package:pos/features/seating_plan/domain/entities/seating_plan_entity.dart';
import 'package:pos/features/seating_plan/domain/repository/seating_plan_repository.dart';

class GetSeatingPlanFloorsUseCase {
  final SeatingPlanRepository repository;

  GetSeatingPlanFloorsUseCase({required this.repository});

  Future<List<SeatingPlanFloorEntity>> call({required String uniqueId}) async {
    return await repository.getFloors(uniqueId: uniqueId);
  }
}
