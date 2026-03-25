import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/branches/domain/entities/branch_form_data_entity.dart';
import 'package:pos/features/branches/domain/repository/branches_repository.dart';

class GetBranchFormDataUseCase {
  final BranchesRepository repository;

  GetBranchFormDataUseCase(this.repository);

  Future<Either<Failure, BranchFormDataEntity>> call(String uniqueId) async {
    return await repository.getBranchFormData(uniqueId);
  }
}
