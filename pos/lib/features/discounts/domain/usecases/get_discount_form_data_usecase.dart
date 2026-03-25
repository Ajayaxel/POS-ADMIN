import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/discounts/domain/entities/discount_form_data_entity.dart';
import 'package:pos/features/discounts/domain/repository/discounts_repository.dart';

class GetDiscountFormDataUseCase {
  final DiscountsRepository repository;

  GetDiscountFormDataUseCase(this.repository);

  Future<Either<Failure, DiscountFormDataEntity>> call(String uniqueId) async {
    return await repository.getDiscountFormData(uniqueId);
  }
}
