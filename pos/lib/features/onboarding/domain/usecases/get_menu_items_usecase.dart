import 'package:dartz/dartz.dart';
import 'package:pos/core/error/failures.dart';
import 'package:pos/features/onboarding/domain/entities/paginated_menu_items_entity.dart';
import 'package:pos/features/onboarding/domain/repository/onboarding_repository.dart';

class GetMenuItemsUseCase {
  final OnboardingRepository repository;

  GetMenuItemsUseCase(this.repository);

  Future<Either<Failure, PaginatedMenuItemsEntity>> execute(
    String uniqueId, {
    int page = 1,
  }) {
    return repository.getMenuItems(uniqueId, page: page);
  }
}
