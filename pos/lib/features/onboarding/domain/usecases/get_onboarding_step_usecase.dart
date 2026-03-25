import 'package:pos/features/onboarding/domain/repository/onboarding_repository.dart';

class GetOnboardingStepUseCase {
  final OnboardingRepository repository;

  GetOnboardingStepUseCase(this.repository);

  Future<int> execute() {
    return repository.getCompletedStep();
  }
}
