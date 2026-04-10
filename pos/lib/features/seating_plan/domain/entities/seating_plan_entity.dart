import 'package:equatable/equatable.dart';

class SeatingPlanTableEntity extends Equatable {
  final int id;
  final String name;
  final String? shape;
  final int? shapeId;
  final int? branchId;
  final int? floorId;
  final int? zoneId;
  final String? capacity;
  final String status;
  final String? createdAt;
  final String? updatedAt;
  final SeatingPlanBranchEntity? branch;
  final SeatingPlanFloorEntity? floor;
  final SeatingPlanZoneEntity? zone;
  final bool? isActive;

  const SeatingPlanTableEntity({
    required this.id,
    required this.name,
    this.shape,
    this.shapeId,
    this.branchId,
    this.floorId,
    this.zoneId,
    this.capacity,
    required this.status,
    this.createdAt,
    this.updatedAt,
    this.branch,
    this.floor,
    this.zone,
    this.isActive,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    shape,
    shapeId,
    branchId,
    floorId,
    zoneId,
    capacity,
    status,
    createdAt,
    updatedAt,
    branch,
    floor,
    zone,
    isActive,
  ];
}

class SeatingPlanBranchEntity extends Equatable {
  final int id;
  final String name;
  final String? email;
  final String? phone;
  final String? address;

  const SeatingPlanBranchEntity({
    required this.id,
    required this.name,
    this.email,
    this.phone,
    this.address,
  });

  @override
  List<Object?> get props => [id, name, email, phone, address];
}

class SeatingPlanFloorEntity extends Equatable {
  final int id;
  final String name;
  final bool? isActive;
  final String? updatedAt;
  final String? createdAt;
  final SeatingPlanBranchEntity? branch;

  const SeatingPlanFloorEntity({
    required this.id,
    required this.name,
    this.isActive,
    this.updatedAt,
    this.createdAt,
    this.branch,
  });

  @override
  List<Object?> get props => [id, name, isActive, updatedAt, createdAt, branch];
}

class SeatingPlanZoneEntity extends Equatable {
  final int id;
  final String name;
  final bool? isActive;
  final String? updatedAt;
  final String? createdAt;
  final SeatingPlanBranchEntity? branch;
  final SeatingPlanFloorEntity? floor;
  final int? branchId;
  final int? floorId;

  const SeatingPlanZoneEntity({
    required this.id,
    required this.name,
    this.isActive,
    this.updatedAt,
    this.createdAt,
    this.branch,
    this.floor,
    this.branchId,
    this.floorId,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    isActive,
    updatedAt,
    createdAt,
    branch,
    floor,
    branchId,
    floorId,
  ];
}

class SeatingPlanBranchFormDataEntity extends Equatable {
  final int id;
  final String name;
  final String? email;
  final String? phone;
  final String? address;
  final List<SeatingPlanFloorFormDataEntity> floors;

  const SeatingPlanBranchFormDataEntity({
    required this.id,
    required this.name,
    this.email,
    this.phone,
    this.address,
    required this.floors,
  });

  @override
  List<Object?> get props => [id, name, email, phone, address, floors];
}

class SeatingPlanFloorFormDataEntity extends Equatable {
  final int id;
  final String name;
  final int? branchId;
  final bool? isActive;
  final List<SeatingPlanZoneFormDataEntity> zones;

  const SeatingPlanFloorFormDataEntity({
    required this.id,
    required this.name,
    this.branchId,
    this.isActive,
    required this.zones,
  });

  @override
  List<Object?> get props => [id, name, branchId, isActive, zones];
}

class SeatingPlanZoneFormDataEntity extends Equatable {
  final int id;
  final String name;
  final int? branchId;
  final int? floorId;
  final bool? isActive;

  const SeatingPlanZoneFormDataEntity({
    required this.id,
    required this.name,
    this.branchId,
    this.floorId,
    this.isActive,
  });

  @override
  List<Object?> get props => [id, name, branchId, floorId, isActive];
}

class SeatingPlanShapeEntity extends Equatable {
  final int id;
  final String name;

  const SeatingPlanShapeEntity({required this.id, required this.name});

  @override
  List<Object?> get props => [id, name];
}

class SeatingPlanStatusEntity extends Equatable {
  final String name;
  final String label;
  final String value;

  const SeatingPlanStatusEntity({
    required this.name,
    required this.label,
    required this.value,
  });

  @override
  List<Object?> get props => [name, label, value];
}

class SeatingPlanTableFormDataEntity extends Equatable {
  final List<SeatingPlanBranchFormDataEntity> branches;
  final List<SeatingPlanShapeEntity> shapes;
  final List<SeatingPlanStatusEntity> statuses;

  const SeatingPlanTableFormDataEntity({
    required this.branches,
    required this.shapes,
    required this.statuses,
  });

  @override
  List<Object?> get props => [branches, shapes, statuses];
}

class SeatingPlanMergeEntity extends Equatable {
  final int id;
  final int branchId;
  final String branch;
  final String createdBy;
  final String closedBy;
  final List<String> members;
  final String status;
  final String createdAt;
  final String closedAt;
  final List<int> membersId;

  const SeatingPlanMergeEntity({
    required this.id,
    required this.branchId,
    required this.branch,
    required this.createdBy,
    required this.closedBy,
    required this.members,
    required this.status,
    required this.createdAt,
    required this.closedAt,
    required this.membersId,
  });

  @override
  List<Object?> get props => [
    id,
    branchId,
    branch,
    createdBy,
    closedBy,
    members,
    status,
    createdAt,
    closedAt,
    membersId,
  ];
}
