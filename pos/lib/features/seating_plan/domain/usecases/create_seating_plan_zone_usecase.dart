import 'package:pos/features/seating_plan/domain/repository/seating_plan_repository.dart';

class CreateSeatingPlanZoneUseCase {
  final SeatingPlanRepository repository;

  CreateSeatingPlanZoneUseCase({required this.repository});

  Future<void> execute({
    required String uniqueId,
    required Map<String, dynamic> data,
  }) async {
    return await repository.createZone(uniqueId: uniqueId, data: data);
  }
}
