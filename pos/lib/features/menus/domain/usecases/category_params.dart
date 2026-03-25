import 'package:equatable/equatable.dart';

class CategoryParams extends Equatable {
  final int? id;
  final String name;
  final String slug;
  final bool isActive;
  final int? parentId;
  final String? image;

  const CategoryParams({
    this.id,
    required this.name,
    required this.slug,
    required this.isActive,
    this.parentId,
    this.image,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'slug': slug,
      'is_active': isActive,
      'parent_id': parentId,
      'image': image,
    };
  }

  @override
  List<Object?> get props => [id, name, slug, isActive, parentId, image];
}
