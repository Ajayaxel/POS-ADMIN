import 'package:pos/features/seating_plan/domain/repository/seating_plan_repository.dart';

class UpdateSeatingPlanZoneUseCase {
  final SeatingPlanRepository repository;

  UpdateSeatingPlanZoneUseCase({required this.repository});

  Future<void> execute({
    required String uniqueId,
    required int zoneId,
    required Map<String, dynamic> data,
  }) async {
    return await repository.updateZone(
      uniqueId: uniqueId,
      zoneId: zoneId,
      data: data,
    );
  }
}
