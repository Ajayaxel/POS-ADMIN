import 'package:pos/features/seating_plan/domain/entities/seating_plan_entity.dart';
import 'package:pos/features/seating_plan/domain/repository/seating_plan_repository.dart';

class GetSeatingPlanTableFormDataUseCase {
  final SeatingPlanRepository repository;

  GetSeatingPlanTableFormDataUseCase({required this.repository});

  Future<SeatingPlanTableFormDataEntity> call({
    required String uniqueId,
  }) async {
    return await repository.getTableFormData(uniqueId: uniqueId);
  }
}
