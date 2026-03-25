import 'package:pos/features/seating_plan/domain/entities/seating_plan_entity.dart';
import 'package:pos/features/seating_plan/domain/repository/seating_plan_repository.dart';

class GetSeatingPlanZonesUseCase {
  final SeatingPlanRepository repository;

  GetSeatingPlanZonesUseCase({required this.repository});

  Future<List<SeatingPlanZoneEntity>> call({required String uniqueId}) async {
    return await repository.getZones(uniqueId: uniqueId);
  }
}
