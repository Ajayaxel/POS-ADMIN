import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/onboarding/data/models/branch_setup_request.dart';
import 'package:pos/features/onboarding/domain/repository/onboarding_repository.dart';

class SaveBranchSetupUseCase {
  final OnboardingRepository repository;

  SaveBranchSetupUseCase(this.repository);

  Future<Either<Failure, void>> execute(
    String uniqueId,
    BranchSetupRequest request,
  ) {
    return repository.saveBranchSetup(uniqueId, request);
  }
}
