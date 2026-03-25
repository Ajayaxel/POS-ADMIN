import 'package:pos/features/menus/domain/entities/menu_category_entity.dart';

class MenuCategoryModel extends MenuCategoryEntity {
  const MenuCategoryModel({
    required super.id,
    required super.name,
    super.imagePath,
    super.parentId,
    required super.isActive,
    required super.createdAt,
    super.imageUrl,
    super.imageFullPath,
  });

  factory MenuCategoryModel.fromJson(Map<String, dynamic> json) {
    return MenuCategoryModel(
      id: json['id'],
      name: json['name'],
      imagePath: json['image_path'],
      parentId: json['parent_id'],
      isActive: json['is_active'] ?? false,
      createdAt: json['created_at'],
      imageUrl: json['image_url'],
      imageFullPath: json['image_full_path'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'image_path': imagePath,
      'parent_id': parentId,
      'is_active': isActive,
      'created_at': createdAt,
      'image_url': imageUrl,
      'image_full_path': imageFullPath,
    };
  }
}
