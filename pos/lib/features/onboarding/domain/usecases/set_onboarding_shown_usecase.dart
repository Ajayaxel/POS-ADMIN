import 'package:pos/features/onboarding/domain/repository/onboarding_repository.dart';

class SetOnboardingShownUseCase {
  final OnboardingRepository repository;

  SetOnboardingShownUseCase(this.repository);

  Future<void> execute() {
    return repository.setOnboardingShown();
  }
}
