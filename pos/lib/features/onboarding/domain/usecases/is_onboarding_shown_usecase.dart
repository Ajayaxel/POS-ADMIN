import 'package:pos/features/onboarding/domain/repository/onboarding_repository.dart';

class IsOnboardingShownUseCase {
  final OnboardingRepository repository;

  IsOnboardingShownUseCase(this.repository);

  Future<bool> execute() {
    return repository.isOnboardingShown();
  }
}
