import 'package:pos/features/onboarding/data/models/menu_setup_model.dart';
import 'package:pos/features/onboarding/domain/entities/paginated_menu_items_entity.dart';

class PaginatedMenuItemsModel extends PaginatedMenuItemsEntity {
  const PaginatedMenuItemsModel({
    required super.items,
    required super.currentPage,
    required super.lastPage,
    required super.total,
  });

  factory PaginatedMenuItemsModel.fromJson(Map<String, dynamic> json) {
    return PaginatedMenuItemsModel(
      items: (json['data'] as List? ?? [])
          .map((e) => MenuItemModel.fromJson(e))
          .toList(),
      currentPage: json['current_page'] ?? 1,
      lastPage: json['last_page'] ?? 1,
      total: json['total'] ?? 0,
    );
  }
}
