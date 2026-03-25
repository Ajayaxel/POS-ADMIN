import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/discounts/domain/entities/discount_entity.dart';
import 'package:pos/features/discounts/domain/repository/discounts_repository.dart';

class GetDiscountsUseCase {
  final DiscountsRepository repository;

  GetDiscountsUseCase(this.repository);

  Future<Either<Failure, List<DiscountEntity>>> call(String uniqueId) {
    return repository.getDiscounts(uniqueId);
  }
}
