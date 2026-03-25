import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/sales/domain/entities/order_entity.dart';
import 'package:pos/features/sales/domain/repository/sales_repository.dart';

class GetBranchesUseCase {
  final SalesRepository repository;

  GetBranchesUseCase(this.repository);

  Future<Either<Failure, List<BranchEntity>>> execute(String uniqueId) async {
    return await repository.getBranches(uniqueId);
  }
}
