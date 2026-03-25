import 'package:equatable/equatable.dart';

class MenuCategoryEntity extends Equatable {
  final int id;
  final String name;
  final String? imagePath;
  final int? parentId;
  final bool isActive;
  final String createdAt;
  final String? imageUrl;
  final String? imageFullPath;

  const MenuCategoryEntity({
    required this.id,
    required this.name,
    this.imagePath,
    this.parentId,
    required this.isActive,
    required this.createdAt,
    this.imageUrl,
    this.imageFullPath,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    imagePath,
    parentId,
    isActive,
    createdAt,
    imageUrl,
    imageFullPath,
  ];
}
