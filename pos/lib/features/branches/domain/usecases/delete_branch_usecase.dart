import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/branches/domain/repository/branches_repository.dart';

class DeleteBranchUseCase {
  final BranchesRepository repository;

  DeleteBranchUseCase(this.repository);

  Future<Either<Failure, void>> call(String uniqueId, String branchId) {
    return repository.deleteBranch(uniqueId, branchId);
  }
}
