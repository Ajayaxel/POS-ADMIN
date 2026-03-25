import 'package:equatable/equatable.dart';

class MenuParams extends Equatable {
  final int? id; // Null for creation
  final String name;
  final String? image;
  final bool isOnlineVisibility;
  final bool isMenuStatus;
  final String? startingTime;
  final String? endingTime;
  final bool isAllDay;
  final String? date;
  final List<int> menuItemIds;
  final List<int> branchIds;

  const MenuParams({
    this.id,
    required this.name,
    this.image,
    required this.isOnlineVisibility,
    required this.isMenuStatus,
    this.startingTime,
    this.endingTime,
    required this.isAllDay,
    this.date,
    this.menuItemIds = const [],
    required this.branchIds,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'image': image,
      'is_online_visibility': isOnlineVisibility,
      'is_menu_status': isMenuStatus,
      'starting_time': startingTime,
      'ending_time': endingTime,
      'is_all_day': isAllDay,
      'date': date,
      'menu_item_ids': menuItemIds,
      'branch_ids': branchIds,
    };
  }

  @override
  List<Object?> get props => [
    id,
    name,
    image,
    isOnlineVisibility,
    isMenuStatus,
    startingTime,
    endingTime,
    isAllDay,
    date,
    menuItemIds,
    branchIds,
  ];
}
