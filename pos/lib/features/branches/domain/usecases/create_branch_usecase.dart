import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/branches/domain/repository/branches_repository.dart';
import 'package:pos/features/branches/domain/usecases/branch_params.dart';

class CreateBranchUseCase {
  final BranchesRepository repository;

  CreateBranchUseCase(this.repository);

  Future<Either<Failure, void>> call(
    String uniqueId,
    BranchParams params,
  ) async {
    return await repository.createBranch(uniqueId, params);
  }
}
