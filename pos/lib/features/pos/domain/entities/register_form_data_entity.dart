class RegisterBranchEntity {
  final int id;
  final String name;

  RegisterBranchEntity({required this.id, required this.name});
}

class RegisterFormDataEntity {
  final List<RegisterBranchEntity> branches;

  RegisterFormDataEntity({required this.branches});
}
