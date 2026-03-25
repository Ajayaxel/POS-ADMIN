import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/discounts/domain/repository/discounts_repository.dart';

class DeleteDiscountUseCase {
  final DiscountsRepository repository;

  DeleteDiscountUseCase(this.repository);

  Future<Either<Failure, void>> call(String uniqueId, int discountId) {
    return repository.deleteDiscount(uniqueId, discountId);
  }
}
