import 'package:pos/features/onboarding/domain/repository/onboarding_repository.dart';

class SaveOnboardingStepUseCase {
  final OnboardingRepository repository;

  SaveOnboardingStepUseCase(this.repository);

  Future<void> execute(int step) {
    return repository.saveCompletedStep(step);
  }
}
