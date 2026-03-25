import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/branches/domain/entities/branch_entity.dart';
import 'package:pos/features/branches/domain/repository/branches_repository.dart';

class GetAdminBranchesUseCase {
  final BranchesRepository repository;

  GetAdminBranchesUseCase(this.repository);

  Future<Either<Failure, List<BranchEntity>>> call(String uniqueId) {
    return repository.getBranches(uniqueId);
  }
}
