import 'package:pos/features/seating_plan/domain/entities/pos_general_data_entity.dart';
import 'package:pos/features/seating_plan/domain/repository/seating_plan_repository.dart';

class GetPosGeneralDataUseCase {
  final SeatingPlanRepository repository;

  GetPosGeneralDataUseCase({required this.repository});

  Future<PosGeneralDataEntity> call({
    required String uniqueId,
    required int branchId,
  }) async {
    return await repository.getPosGeneralData(
      uniqueId: uniqueId,
      branchId: branchId,
    );
  }
}
