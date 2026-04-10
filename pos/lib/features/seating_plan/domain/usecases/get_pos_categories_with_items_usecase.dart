import 'package:pos/features/seating_plan/domain/entities/pos_category_item_entity.dart';
import 'package:pos/features/seating_plan/domain/repository/seating_plan_repository.dart';

class GetPosCategoriesWithItemsUseCase {
  final SeatingPlanRepository repository;

  GetPosCategoriesWithItemsUseCase({required this.repository});

  Future<List<PosCategoryWithItemsEntity>> call({
    required String uniqueId,
    required int menuId,
  }) async {
    return await repository.getPosCategoriesWithItems(
      uniqueId: uniqueId,
      menuId: menuId,
    );
  }
}
