import 'package:equatable/equatable.dart';
import 'package:pos/features/menus/domain/entities/menu_category_entity.dart';

class CategoryFormDataEntity extends Equatable {
  final List<MenuCategoryEntity> categories;

  const CategoryFormDataEntity({required this.categories});

  @override
  List<Object?> get props => [categories];
}
