import 'package:dartz/dartz.dart';
import 'package:pos/core/error/exceptions.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/branches/data/datasource/branches_remote_datasource.dart';
import 'package:pos/features/branches/domain/entities/branch_entity.dart';
import 'package:pos/features/branches/domain/entities/branch_form_data_entity.dart';
import 'package:pos/features/branches/domain/repository/branches_repository.dart';
import 'package:pos/features/branches/domain/usecases/branch_params.dart';

class BranchesRepositoryImpl implements BranchesRepository {
  final BranchesRemoteDataSource remoteDataSource;

  BranchesRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<BranchEntity>>> getBranches(
    String uniqueId,
  ) async {
    try {
      final branches = await remoteDataSource.getBranches(uniqueId);
      return Right(branches);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteBranch(
    String uniqueId,
    String branchId,
  ) async {
    try {
      await remoteDataSource.deleteBranch(uniqueId, branchId);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, BranchFormDataEntity>> getBranchFormData(
    String uniqueId,
  ) async {
    try {
      final formData = await remoteDataSource.getBranchFormData(uniqueId);
      return Right(formData);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> createBranch(
    String uniqueId,
    BranchParams params,
  ) async {
    try {
      await remoteDataSource.createBranch(uniqueId, params.toJson());
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateBranch(
    String uniqueId,
    int branchId,
    BranchParams params,
  ) async {
    try {
      await remoteDataSource.updateBranch(uniqueId, branchId, params.toJson());
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
}
