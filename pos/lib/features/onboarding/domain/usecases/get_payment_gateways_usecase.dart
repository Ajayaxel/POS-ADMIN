import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/onboarding/domain/entities/payment_gateway_entity.dart';
import 'package:pos/features/onboarding/domain/repository/onboarding_repository.dart';

class GetPaymentGatewaysUseCase {
  final OnboardingRepository repository;

  GetPaymentGatewaysUseCase(this.repository);

  Future<Either<Failure, List<PaymentGatewayEntity>>> execute(String uniqueId) {
    return repository.getPaymentGateways(uniqueId);
  }
}
