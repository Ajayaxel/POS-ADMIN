import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/branches/domain/entities/branch_entity.dart';
import 'package:pos/features/branches/domain/entities/branch_form_data_entity.dart';
import 'package:pos/features/branches/domain/usecases/branch_params.dart';

abstract class BranchesRepository {
  Future<Either<Failure, List<BranchEntity>>> getBranches(String uniqueId);
  Future<Either<Failure, void>> deleteBranch(String uniqueId, String branchId);
  Future<Either<Failure, BranchFormDataEntity>> getBranchFormData(
    String uniqueId,
  );
  Future<Either<Failure, void>> createBranch(
    String uniqueId,
    BranchParams params,
  );
  Future<Either<Failure, void>> updateBranch(
    String uniqueId,
    int branchId,
    BranchParams params,
  );
}
