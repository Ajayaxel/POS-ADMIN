import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/onboarding/data/models/menu_item_request.dart';
import 'package:pos/features/onboarding/domain/repository/onboarding_repository.dart';

class SaveMenuItemUseCase {
  final OnboardingRepository repository;

  SaveMenuItemUseCase(this.repository);

  Future<Either<Failure, void>> execute(
    String uniqueId,
    MenuItemRequest request,
  ) {
    return repository.saveMenuItem(uniqueId, request);
  }
}
