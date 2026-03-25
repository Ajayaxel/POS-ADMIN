import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/discounts/domain/repository/discounts_repository.dart';

class CreateDiscountUseCase {
  final DiscountsRepository repository;

  CreateDiscountUseCase(this.repository);

  Future<Either<Failure, void>> call(
    String uniqueId,
    Map<String, dynamic> body,
  ) async {
    return await repository.createDiscount(uniqueId, body);
  }
}
