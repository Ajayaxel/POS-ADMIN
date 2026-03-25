import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/sales/domain/entities/order_entity.dart';
import 'package:pos/features/sales/domain/repository/sales_repository.dart';

class GetOrdersUseCase {
  final SalesRepository repository;

  GetOrdersUseCase(this.repository);

  Future<Either<Failure, PaginatedOrdersEntity>> execute(
    String uniqueId, {
    required int branchId,
    int page = 1,
  }) async {
    return await repository.getOrders(uniqueId, branchId: branchId, page: page);
  }
}
