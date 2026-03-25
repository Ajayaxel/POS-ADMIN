import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/onboarding/domain/entities/menu_setup_entity.dart';
import 'package:pos/features/onboarding/domain/repository/onboarding_repository.dart';

class GetMenuSetupUseCase {
  final OnboardingRepository repository;

  GetMenuSetupUseCase(this.repository);

  Future<Either<Failure, MenuSetupEntity>> execute(String uniqueId) {
    return repository.getMenuSetup(uniqueId);
  }
}
