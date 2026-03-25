import 'package:equatable/equatable.dart';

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
  ];
}
