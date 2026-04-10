import 'package:pos/features/menus/domain/entities/menu_entity.dart';

class MenuBranchModel extends MenuBranchEntity {
  const MenuBranchModel({required super.id, required super.name});

  factory MenuBranchModel.fromJson(Map<String, dynamic> json) {
    return MenuBranchModel(id: json['id'], name: json['name']);
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name};
  }
}

class MenuModel extends MenuEntity {
  const MenuModel({
    required super.id,
    required super.name,
    super.imagePath,
    required super.isOnlineVisibility,
    required super.isMenuStatus,
    super.startingTime,
    super.endingTime,
    super.date,
    required super.isAllDay,
    required super.createdAt,
    required super.menuItemsCount,
    super.imageUrl,
    super.branches,
  });

  factory MenuModel.fromJson(Map<String, dynamic> json) {
    return MenuModel(
      id: json['id'],
      name: json['name'],
      imagePath: json['image_path'],
      isOnlineVisibility: json['is_online_visibility'] ?? false,
      isMenuStatus: json['is_menu_status'] ?? false,
      startingTime: json['starting_time'],
      endingTime: json['ending_time'],
      date: json['date'],
      isAllDay: json['is_all_day'] ?? false,
      createdAt: json['created_at'],
      menuItemsCount: json['menu_items_count'] ?? 0,
      imageUrl: json['image_url'],
      branches: json['branches'] != null
          ? (json['branches'] as List)
                .map((b) => MenuBranchModel.fromJson(b))
                .toList()
          : const [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'image_path': imagePath,
      'is_online_visibility': isOnlineVisibility,
      'is_menu_status': isMenuStatus,
      'starting_time': startingTime,
      'ending_time': endingTime,
      'date': date,
      'is_all_day': isAllDay,
      'created_at': createdAt,
      'menu_items_count': menuItemsCount,
      'image_url': imageUrl,
      'branches': branches.map((b) => (b as MenuBranchModel).toJson()).toList(),
    };
  }
}
