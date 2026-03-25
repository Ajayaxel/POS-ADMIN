import 'package:pos/features/seating_plan/domain/repository/seating_plan_repository.dart';

class DeleteSeatingPlanZoneUseCase {
  final SeatingPlanRepository repository;

  DeleteSeatingPlanZoneUseCase({required this.repository});

  Future<void> call({required String uniqueId, required int zoneId}) async {
    return await repository.deleteZone(uniqueId: uniqueId, zoneId: zoneId);
  }
}
