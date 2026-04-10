import 'package:equatable/equatable.dart';

abstract class SeatingPlanEvent extends Equatable {
  const SeatingPlanEvent();

  @override
  List<Object?> get props => [];
}

class GetSeatingPlanTablesRequested extends SeatingPlanEvent {
  final String uniqueId;

  const GetSeatingPlanTablesRequested({required this.uniqueId});

  @override
  List<Object?> get props => [uniqueId];
}

class GetSeatingPlanTablesByBranchRequested extends SeatingPlanEvent {
  final String uniqueId;
  final int branchId;

  const GetSeatingPlanTablesByBranchRequested({
    required this.uniqueId,
    required this.branchId,
  });

  @override
  List<Object?> get props => [uniqueId, branchId];
}

class GetSeatingPlanZonesRequested extends SeatingPlanEvent {
  final String uniqueId;

  const GetSeatingPlanZonesRequested({required this.uniqueId});

  @override
  List<Object?> get props => [uniqueId];
}

class GetSeatingPlanFloorsRequested extends SeatingPlanEvent {
  final String uniqueId;

  const GetSeatingPlanFloorsRequested({required this.uniqueId});

  @override
  List<Object?> get props => [uniqueId];
}

class DeleteSeatingPlanTableRequested extends SeatingPlanEvent {
  final String uniqueId;
  final int tableId;

  const DeleteSeatingPlanTableRequested({
    required this.uniqueId,
    required this.tableId,
  });

  @override
  List<Object?> get props => [uniqueId, tableId];
}

class DeleteSeatingPlanZoneRequested extends SeatingPlanEvent {
  final String uniqueId;
  final int zoneId;

  const DeleteSeatingPlanZoneRequested({
    required this.uniqueId,
    required this.zoneId,
  });

  @override
  List<Object?> get props => [uniqueId, zoneId];
}

class DeleteSeatingPlanFloorRequested extends SeatingPlanEvent {
  final String uniqueId;
  final int floorId;

  const DeleteSeatingPlanFloorRequested({
    required this.uniqueId,
    required this.floorId,
  });

  @override
  List<Object?> get props => [uniqueId, floorId];
}

class UpdateSeatingPlanTableRequested extends SeatingPlanEvent {
  final String uniqueId;
  final int tableId;
  final Map<String, dynamic> data;

  const UpdateSeatingPlanTableRequested({
    required this.uniqueId,
    required this.tableId,
    required this.data,
  });

  @override
  List<Object?> get props => [uniqueId, tableId, data];
}

class GetSeatingPlanTableFormDataRequested extends SeatingPlanEvent {
  final String uniqueId;

  const GetSeatingPlanTableFormDataRequested({required this.uniqueId});

  @override
  List<Object?> get props => [uniqueId];
}

class GetSeatingPlanMergesRequested extends SeatingPlanEvent {
  final String uniqueId;

  const GetSeatingPlanMergesRequested({required this.uniqueId});

  @override
  List<Object?> get props => [uniqueId];
}

class DeleteSeatingPlanMergeRequested extends SeatingPlanEvent {
  final String uniqueId;
  final int mergeId;

  const DeleteSeatingPlanMergeRequested({
    required this.uniqueId,
    required this.mergeId,
  });

  @override
  List<Object?> get props => [uniqueId, mergeId];
}

class CreateSeatingPlanZoneRequested extends SeatingPlanEvent {
  final String uniqueId;
  final Map<String, dynamic> data;

  const CreateSeatingPlanZoneRequested({
    required this.uniqueId,
    required this.data,
  });

  @override
  List<Object?> get props => [uniqueId, data];
}

class UpdateSeatingPlanZoneRequested extends SeatingPlanEvent {
  final String uniqueId;
  final int zoneId;
  final Map<String, dynamic> data;

  const UpdateSeatingPlanZoneRequested({
    required this.uniqueId,
    required this.zoneId,
    required this.data,
  });

  @override
  List<Object?> get props => [uniqueId, zoneId, data];
}

class GetSeatingPlanZoneFormDataRequested extends SeatingPlanEvent {
  final String uniqueId;

  const GetSeatingPlanZoneFormDataRequested({required this.uniqueId});

  @override
  List<Object?> get props => [uniqueId];
}

class CreateSeatingPlanFloorRequested extends SeatingPlanEvent {
  final String uniqueId;
  final Map<String, dynamic> data;

  const CreateSeatingPlanFloorRequested({
    required this.uniqueId,
    required this.data,
  });

  @override
  List<Object?> get props => [uniqueId, data];
}

class UpdateSeatingPlanFloorRequested extends SeatingPlanEvent {
  final String uniqueId;
  final int floorId;
  final Map<String, dynamic> data;

  const UpdateSeatingPlanFloorRequested({
    required this.uniqueId,
    required this.floorId,
    required this.data,
  });

  @override
  List<Object?> get props => [uniqueId, floorId, data];
}

class GetSeatingPlanFloorFormDataRequested extends SeatingPlanEvent {
  final String uniqueId;

  const GetSeatingPlanFloorFormDataRequested({required this.uniqueId});

  @override
  List<Object?> get props => [uniqueId];
}

class CreateSeatingPlanTableRequested extends SeatingPlanEvent {
  final String uniqueId;
  final Map<String, dynamic> data;

  const CreateSeatingPlanTableRequested({
    required this.uniqueId,
    required this.data,
  });

  @override
  List<Object?> get props => [uniqueId, data];
}

class GetPosGeneralDataRequested extends SeatingPlanEvent {
  final String uniqueId;
  final int branchId;

  const GetPosGeneralDataRequested({
    required this.uniqueId,
    required this.branchId,
  });

  @override
  List<Object?> get props => [uniqueId, branchId];
}

class GetPosCategoriesWithItemsRequested extends SeatingPlanEvent {
  final String uniqueId;
  final int menuId;

  const GetPosCategoriesWithItemsRequested({
    required this.uniqueId,
    required this.menuId,
  });

  @override
  List<Object?> get props => [uniqueId, menuId];
}

class GetPosOrdersByBranchRequested extends SeatingPlanEvent {
  final String uniqueId;
  final int branchId;

  const GetPosOrdersByBranchRequested({
    required this.uniqueId,
    required this.branchId,
  });

  @override
  List<Object?> get props => [uniqueId, branchId];
}
