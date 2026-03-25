class SupplierBranchEntity {
  final int id;
  final String name;

  SupplierBranchEntity({required this.id, required this.name});
}

class SupplierFormDataEntity {
  final List<SupplierBranchEntity> branches;

  SupplierFormDataEntity({required this.branches});
}
