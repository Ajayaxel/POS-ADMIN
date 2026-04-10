import 'package:equatable/equatable.dart';

class PosCategoryWithItemsEntity extends Equatable {
  final int id;
  final String name;
  final String? imagePath;
  final String? imageUrl;
  final List<PosMenuItemEntity> menuItems;

  const PosCategoryWithItemsEntity({
    required this.id,
    required this.name,
    this.imagePath,
    this.imageUrl,
    required this.menuItems,
  });

  @override
  List<Object?> get props => [id, name, imagePath, imageUrl, menuItems];
}

class PosMenuItemEntity extends Equatable {
  final int id;
  final String name;
  final String? variant;
  final String? description;
  final String price;
  final String? imageUrl;
  final String? variations;
  final int? branchId;

  const PosMenuItemEntity({
    required this.id,
    required this.name,
    this.variant,
    this.description,
    required this.price,
    this.imageUrl,
    this.variations,
    this.branchId,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    variant,
    description,
    price,
    imageUrl,
    variations,
    branchId,
  ];
}
