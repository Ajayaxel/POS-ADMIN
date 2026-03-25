import 'package:pos/features/seating_plan/domain/repository/seating_plan_repository.dart';

class UpdateSeatingPlanTableUseCase {
  final SeatingPlanRepository repository;

  UpdateSeatingPlanTableUseCase({required this.repository});

  Future<void> call({
    required String uniqueId,
    required int tableId,
    required Map<String, dynamic> data,
  }) async {
    return await repository.updateTable(
      uniqueId: uniqueId,
      tableId: tableId,
      data: data,
    );
  }
}
