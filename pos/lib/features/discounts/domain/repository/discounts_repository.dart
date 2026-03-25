import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/discounts/domain/entities/discount_entity.dart';

import 'package:pos/features/discounts/domain/entities/discount_form_data_entity.dart';

abstract class DiscountsRepository {
  Future<Either<Failure, List<DiscountEntity>>> getDiscounts(String uniqueId);
  Future<Either<Failure, void>> deleteDiscount(String uniqueId, int discountId);
  Future<Either<Failure, void>> updateDiscount(
    String uniqueId,
    int discountId,
    Map<String, dynamic> body,
  );
  Future<Either<Failure, void>> createDiscount(
    String uniqueId,
    Map<String, dynamic> body,
  );
  Future<Either<Failure, DiscountFormDataEntity>> getDiscountFormData(
    String uniqueId,
  );
}
