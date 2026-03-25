import 'package:equatable/equatable.dart';
import 'package:pos/features/onboarding/domain/entities/menu_setup_entity.dart';

class PaginatedMenuItemsEntity extends Equatable {
  final List<MenuItemEntity> items;
  final int currentPage;
  final int lastPage;
  final int total;

  const PaginatedMenuItemsEntity({
    required this.items,
    required this.currentPage,
    required this.lastPage,
    required this.total,
  });

  @override
  List<Object?> get props => [items, currentPage, lastPage, total];
}
