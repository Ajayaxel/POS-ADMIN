import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/onboarding/domain/entities/business_setup_entity.dart';
import 'package:pos/features/onboarding/domain/repository/onboarding_repository.dart';

class GetBusinessSetupUseCase {
  final OnboardingRepository repository;

  GetBusinessSetupUseCase(this.repository);

  Future<Either<Failure, BusinessSetupEntity>> execute(String uniqueId) {
    return repository.getBusinessSetup(uniqueId);
  }
}
