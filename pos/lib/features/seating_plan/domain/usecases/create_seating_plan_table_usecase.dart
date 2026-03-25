import 'package:pos/features/seating_plan/domain/repository/seating_plan_repository.dart';

class CreateSeatingPlanTableUseCase {
  final SeatingPlanRepository repository;

  CreateSeatingPlanTableUseCase({required this.repository});

  Future<void> execute({
    required String uniqueId,
    required Map<String, dynamic> data,
  }) async {
    return await repository.createTable(uniqueId: uniqueId, data: data);
  }
}
