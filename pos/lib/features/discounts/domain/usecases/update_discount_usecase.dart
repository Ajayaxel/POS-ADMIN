import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/discounts/domain/repository/discounts_repository.dart';

class UpdateDiscountUseCase {
  final DiscountsRepository repository;

  UpdateDiscountUseCase(this.repository);

  Future<Either<Failure, void>> call(
    String uniqueId,
    int discountId,
    Map<String, dynamic> body,
  ) {
    return repository.updateDiscount(uniqueId, discountId, body);
  }
}
