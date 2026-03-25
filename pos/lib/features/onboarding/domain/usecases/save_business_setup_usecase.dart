import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/onboarding/data/models/business_setup_request.dart';
import 'package:pos/features/onboarding/domain/repository/onboarding_repository.dart';

class SaveBusinessSetupUseCase {
  final OnboardingRepository repository;

  SaveBusinessSetupUseCase(this.repository);

  Future<Either<Failure, void>> execute(
    String uniqueId,
    BusinessSetupRequest request,
  ) {
    return repository.saveBusinessSetup(uniqueId, request);
  }
}
