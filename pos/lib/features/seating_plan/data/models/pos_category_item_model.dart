import 'package:pos/features/seating_plan/domain/entities/pos_category_item_entity.dart';

class PosCategoryWithItemsModel extends PosCategoryWithItemsEntity {
  const PosCategoryWithItemsModel({
    required super.id,
    required super.name,
    super.imagePath,
    super.imageUrl,
    required super.menuItems,
  });

  factory PosCategoryWithItemsModel.fromJson(Map<String, dynamic> json) {
    return PosCategoryWithItemsModel(
      id: json['id'],
      name: json['name'] ?? '',
      imagePath: json['image_path'],
      imageUrl: json['image_url'],
      menuItems:
          (json['menu_items'] as List?)
              ?.map<PosMenuItemEntity>((i) => PosMenuItemModel.fromJson(i))
              .toList() ??
          [],
    );
  }
}

class PosMenuItemModel extends PosMenuItemEntity {
  const PosMenuItemModel({
    required super.id,
    required super.name,
    super.variant,
    super.description,
    required super.price,
    super.imageUrl,
    super.variations,
    super.branchId,
  });

  factory PosMenuItemModel.fromJson(Map<String, dynamic> json) {
    return PosMenuItemModel(
      id: json['id'],
      name: json['name'] ?? '',
      variant: json['variant'],
      description: json['description'],
      price: json['price']?.toString() ?? '0.00',
      imageUrl: json['image_full_path'] ?? json['image_url'],
      variations: json['variations'],
      branchId: json['branch_id'],
    );
  }
}
