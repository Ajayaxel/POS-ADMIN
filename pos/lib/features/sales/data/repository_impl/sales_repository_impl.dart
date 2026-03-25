import 'package:dartz/dartz.dart';
import 'package:pos/core/error/exceptions.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/sales/data/datasource/sales_remote_datasource.dart';
import 'package:pos/features/sales/domain/entities/order_entity.dart';
import 'package:pos/features/sales/domain/repository/sales_repository.dart';

class SalesRepositoryImpl implements SalesRepository {
  final SalesRemoteDataSource remoteDataSource;

  SalesRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<BranchEntity>>> getBranches(
    String uniqueId,
  ) async {
    try {
      final result = await remoteDataSource.getBranches(uniqueId);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, PaginatedOrdersEntity>> getOrders(
    String uniqueId, {
    required int branchId,
    int page = 1,
  }) async {
    try {
      final result = await remoteDataSource.getOrders(
        uniqueId,
        branchId: branchId,
        page: page,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
