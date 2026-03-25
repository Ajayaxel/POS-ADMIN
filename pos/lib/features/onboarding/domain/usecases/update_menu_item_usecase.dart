import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/onboarding/data/models/menu_item_request.dart';
import 'package:pos/features/onboarding/domain/repository/onboarding_repository.dart';

class UpdateMenuItemUseCase {
  final OnboardingRepository repository;

  UpdateMenuItemUseCase(this.repository);

  Future<Either<Failure, void>> execute(
    String uniqueId,
    int itemId,
    MenuItemRequest request,
  ) {
    return repository.updateMenuItem(uniqueId, itemId, request);
  }
}
