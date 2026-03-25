import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/sales/domain/entities/order_entity.dart';

abstract class SalesRepository {
  Future<Either<Failure, PaginatedOrdersEntity>> getOrders(
    String uniqueId, {
    required int branchId,
    int page = 1,
  });
  Future<Either<Failure, List<BranchEntity>>> getBranches(String uniqueId);
}
