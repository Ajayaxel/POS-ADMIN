import 'package:equatable/equatable.dart';
import 'package:pos/features/menus/data/models/menu_category_model.dart';

class CategoryFormDataModel extends Equatable {
  final List<MenuCategoryModel> categories;

  const CategoryFormDataModel({required this.categories});

  factory CategoryFormDataModel.fromJson(Map<String, dynamic> json) {
    return CategoryFormDataModel(
      categories: (json['categories'] as List? ?? [])
          .map((item) => MenuCategoryModel.fromJson(item))
          .toList(),
    );
  }

  @override
  List<Object?> get props => [categories];
}
