import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/subscription/domain/entities/subscription_plan_entity.dart';
import 'package:pos/features/subscription/domain/repository/subscription_repository.dart';

class GetSubscriptionPlansUseCase {
  final SubscriptionRepository repository;

  GetSubscriptionPlansUseCase(this.repository);

  Future<Either<Failure, List<SubscriptionPlanEntity>>> execute(
    String uniqueId,
  ) {
    return repository.getSubscriptionPlans(uniqueId);
  }
}
