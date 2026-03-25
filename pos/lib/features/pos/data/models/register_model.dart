import '../../domain/entities/register_entity.dart';

class RegisterModel extends RegisterEntity {
  RegisterModel({
    required super.id,
    required super.name,
    super.branchId,
    required super.branch,
    required super.code,
    super.note,
    required super.status,
    required super.createdAt,
    required super.updatedAt,
  });

  factory RegisterModel.fromJson(Map<String, dynamic> json) {
    return RegisterModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      branchId: json['branch_id'],
      branch: json['branch'] ?? '',
      code: json['code'] ?? '',
      note: json['note'],
      status: json['status'] ?? '',
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'branch_id': branchId,
      'branch': branch,
      'code': code,
      'note': note,
      'status': status,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}
