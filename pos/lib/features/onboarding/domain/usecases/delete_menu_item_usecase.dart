import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/onboarding/domain/repository/onboarding_repository.dart';

class DeleteMenuItemUseCase {
  final OnboardingRepository repository;

  DeleteMenuItemUseCase(this.repository);

  Future<Either<Failure, void>> execute(String uniqueId, int itemId) {
    return repository.deleteMenuItem(uniqueId, itemId);
  }
}
