class RegisterEntity {
  final int id;
  final String name;
  final int? branchId;
  final String branch;
  final String code;
  final String? note;
  final String status;
  final String createdAt;
  final String updatedAt;

  RegisterEntity({
    required this.id,
    required this.name,
    this.branchId,
    required this.branch,
    required this.code,
    this.note,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });
}
