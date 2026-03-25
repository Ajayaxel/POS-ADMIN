import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/branches/domain/repository/branches_repository.dart';
import 'package:pos/features/branches/domain/usecases/branch_params.dart';

class UpdateBranchUseCase {
  final BranchesRepository repository;

  UpdateBranchUseCase(this.repository);

  Future<Either<Failure, void>> call(
    String uniqueId,
    int branchId,
    BranchParams params,
  ) async {
    return await repository.updateBranch(uniqueId, branchId, params);
  }
}
