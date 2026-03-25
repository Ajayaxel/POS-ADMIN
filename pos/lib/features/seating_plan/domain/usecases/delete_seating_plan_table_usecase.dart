import 'package:pos/features/seating_plan/domain/repository/seating_plan_repository.dart';

class DeleteSeatingPlanTableUseCase {
  final SeatingPlanRepository repository;

  DeleteSeatingPlanTableUseCase({required this.repository});

  Future<void> call({required String uniqueId, required int tableId}) async {
    return await repository.deleteTable(uniqueId: uniqueId, tableId: tableId);
  }
}
