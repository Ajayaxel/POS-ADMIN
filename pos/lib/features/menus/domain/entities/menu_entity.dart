import 'package:equatable/equatable.dart';

class MenuBranchEntity extends Equatable {
  final int id;
  final String name;

  const MenuBranchEntity({required this.id, required this.name});

  @override
  List<Object?> get props => [id, name];
}

class MenuEntity extends Equatable {
  final int id;
  final String name;
  final String? imagePath;
  final bool isOnlineVisibility;
  final bool isMenuStatus;
  final String? startingTime;
  final String? endingTime;
  final String? date;
  final bool isAllDay;
  final String createdAt;
  final int menuItemsCount;
  final String? imageUrl;
  final List<MenuBranchEntity> branches;

  const MenuEntity({
    required this.id,
    required this.name,
    this.imagePath,
    required this.isOnlineVisibility,
    required this.isMenuStatus,
    this.startingTime,
    this.endingTime,
    this.date,
    required this.isAllDay,
    required this.createdAt,
    required this.menuItemsCount,
    this.imageUrl,
    this.branches = const [],
  });

  @override
  List<Object?> get props => [
    id,
    name,
    imagePath,
    isOnlineVisibility,
    isMenuStatus,
    startingTime,
    endingTime,
    date,
    isAllDay,
    createdAt,
    menuItemsCount,
    imageUrl,
    branches,
  ];
}
