import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/onboarding/data/models/inventory_setup_request.dart';
import 'package:pos/features/onboarding/domain/repository/onboarding_repository.dart';

class SaveInventorySetupUseCase {
  final OnboardingRepository repository;

  SaveInventorySetupUseCase(this.repository);

  Future<Either<Failure, void>> execute(
    String uniqueId,
    InventorySetupRequest request,
  ) {
    return repository.saveInventorySetup(uniqueId, request);
  }
}
