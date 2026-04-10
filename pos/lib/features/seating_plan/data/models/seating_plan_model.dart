import 'package:pos/features/seating_plan/domain/entities/seating_plan_entity.dart';

class SeatingPlanTableModel extends SeatingPlanTableEntity {
  const SeatingPlanTableModel({
    required super.id,
    required super.name,
    super.shape,
    super.shapeId,
    super.branchId,
    super.floorId,
    super.zoneId,
    super.capacity,
    required super.status,
    super.createdAt,
    super.updatedAt,
    super.branch,
    super.floor,
    super.zone,
    super.isActive,
  });

  factory SeatingPlanTableModel.fromJson(Map<String, dynamic> json) {
    return SeatingPlanTableModel(
      id: json['id'],
      name: json['name'],
      shape: json['shape'],
      shapeId: json['shape_id'],
      branchId: json['branch_id'],
      floorId: json['floor_id'],
      zoneId: json['zone_id'],
      capacity: json['capacity']?.toString(),
      status: json['status'] ?? 'available',
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      branch: json['branch'] != null
          ? SeatingPlanBranchModel.fromJson(json['branch'])
          : null,
      floor: json['floor'] != null
          ? SeatingPlanFloorModel.fromJson(json['floor'])
          : null,
      zone: json['zone'] != null
          ? SeatingPlanZoneModel.fromJson(json['zone'])
          : null,
      isActive: json['is_active'],
    );
  }
}

class SeatingPlanBranchModel extends SeatingPlanBranchEntity {
  const SeatingPlanBranchModel({
    required super.id,
    required super.name,
    super.email,
    super.phone,
    super.address,
  });

  factory SeatingPlanBranchModel.fromJson(Map<String, dynamic> json) {
    return SeatingPlanBranchModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      address: json['address'],
    );
  }
}

class SeatingPlanFloorModel extends SeatingPlanFloorEntity {
  const SeatingPlanFloorModel({
    required super.id,
    required super.name,
    super.isActive,
    super.updatedAt,
    super.createdAt,
    super.branch,
  });

  factory SeatingPlanFloorModel.fromJson(Map<String, dynamic> json) {
    return SeatingPlanFloorModel(
      id: json['id'],
      name: json['name'],
      isActive: json['is_active'],
      updatedAt: json['updated_at'],
      createdAt: json['created_at'],
      branch: json['branch'] != null
          ? SeatingPlanBranchModel.fromJson(json['branch'])
          : null,
    );
  }
}

class SeatingPlanZoneModel extends SeatingPlanZoneEntity {
  const SeatingPlanZoneModel({
    required super.id,
    required super.name,
    super.isActive,
    super.updatedAt,
    super.createdAt,
    super.branch,
    super.floor,
    super.branchId,
    super.floorId,
  });

  factory SeatingPlanZoneModel.fromJson(Map<String, dynamic> json) {
    return SeatingPlanZoneModel(
      id: json['id'],
      name: json['name'],
      isActive: json['is_active'],
      updatedAt: json['updated_at'],
      createdAt: json['created_at'],
      branch: json['branch'] != null
          ? SeatingPlanBranchModel.fromJson(json['branch'])
          : null,
      floor: json['floor'] != null
          ? SeatingPlanFloorModel.fromJson(json['floor'])
          : null,
      branchId: json['branch_id'],
      floorId: json['floor_id'],
    );
  }
}

class SeatingPlanBranchFormDataModel extends SeatingPlanBranchFormDataEntity {
  const SeatingPlanBranchFormDataModel({
    required super.id,
    required super.name,
    super.email,
    super.phone,
    super.address,
    required super.floors,
  });

  factory SeatingPlanBranchFormDataModel.fromJson(Map<String, dynamic> json) {
    return SeatingPlanBranchFormDataModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      address: json['address'],
      floors:
          (json['floors'] as List?)
              ?.map<SeatingPlanFloorFormDataEntity>(
                (e) => SeatingPlanFloorFormDataModel.fromJson(e),
              )
              .toList() ??
          [],
    );
  }
}

class SeatingPlanFloorFormDataModel extends SeatingPlanFloorFormDataEntity {
  const SeatingPlanFloorFormDataModel({
    required super.id,
    required super.name,
    super.branchId,
    super.isActive,
    required super.zones,
  });

  factory SeatingPlanFloorFormDataModel.fromJson(Map<String, dynamic> json) {
    return SeatingPlanFloorFormDataModel(
      id: json['id'],
      name: json['name'],
      branchId: json['branch_id'],
      isActive: json['is_active'],
      zones:
          (json['zones'] as List?)
              ?.map<SeatingPlanZoneFormDataEntity>(
                (e) => SeatingPlanZoneFormDataModel.fromJson(e),
              )
              .toList() ??
          [],
    );
  }
}

class SeatingPlanZoneFormDataModel extends SeatingPlanZoneFormDataEntity {
  const SeatingPlanZoneFormDataModel({
    required super.id,
    required super.name,
    super.branchId,
    super.floorId,
    super.isActive,
  });

  factory SeatingPlanZoneFormDataModel.fromJson(Map<String, dynamic> json) {
    return SeatingPlanZoneFormDataModel(
      id: json['id'],
      name: json['name'],
      branchId: json['branch_id'],
      floorId: json['floor_id'],
      isActive: json['is_active'],
    );
  }
}

class SeatingPlanShapeModel extends SeatingPlanShapeEntity {
  const SeatingPlanShapeModel({required super.id, required super.name});

  factory SeatingPlanShapeModel.fromJson(Map<String, dynamic> json) {
    return SeatingPlanShapeModel(id: json['id'], name: json['name']);
  }
}

class SeatingPlanStatusModel extends SeatingPlanStatusEntity {
  const SeatingPlanStatusModel({
    required super.name,
    required super.label,
    required super.value,
  });

  factory SeatingPlanStatusModel.fromJson(Map<String, dynamic> json) {
    return SeatingPlanStatusModel(
      name: json['name'],
      label: json['label'],
      value: json['value'],
    );
  }
}

class SeatingPlanTableFormDataModel extends SeatingPlanTableFormDataEntity {
  const SeatingPlanTableFormDataModel({
    required super.branches,
    required super.shapes,
    required super.statuses,
  });

  factory SeatingPlanTableFormDataModel.fromJson(Map<String, dynamic> json) {
    return SeatingPlanTableFormDataModel(
      branches:
          (json['branches'] as List?)
              ?.map<SeatingPlanBranchFormDataEntity>(
                (e) => SeatingPlanBranchFormDataModel.fromJson(e),
              )
              .toList() ??
          [],
      shapes:
          (json['shapes'] as List?)
              ?.map<SeatingPlanShapeEntity>(
                (e) => SeatingPlanShapeModel.fromJson(e),
              )
              .toList() ??
          [],
      statuses:
          (json['statuses'] as List?)
              ?.map<SeatingPlanStatusEntity>(
                (e) => SeatingPlanStatusModel.fromJson(e),
              )
              .toList() ??
          [],
    );
  }
}

class SeatingPlanMergeModel extends SeatingPlanMergeEntity {
  const SeatingPlanMergeModel({
    required super.id,
    required super.branchId,
    required super.branch,
    required super.createdBy,
    required super.closedBy,
    required super.members,
    required super.status,
    required super.createdAt,
    required super.closedAt,
    required super.membersId,
  });

  factory SeatingPlanMergeModel.fromJson(Map<String, dynamic> json) {
    return SeatingPlanMergeModel(
      id: json['id'],
      branchId: json['branch_id'],
      branch: json['branch'],
      createdBy: json['created_by'] ?? '-',
      closedBy: json['closed_by'] ?? '-',
      members: List<String>.from(json['members'] ?? []),
      status: json['status'],
      createdAt: json['created_at'],
      closedAt: json['closed_at'] ?? '-',
      membersId: List<int>.from(json['membersId'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'branch_id': branchId,
      'branch': branch,
      'created_by': createdBy,
      'closed_by': closedBy,
      'members': members,
      'status': status,
      'created_at': createdAt,
      'closed_at': closedAt,
      'membersId': membersId,
    };
  }
}
