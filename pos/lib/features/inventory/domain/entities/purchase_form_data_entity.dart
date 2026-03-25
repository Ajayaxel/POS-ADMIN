class PurchaseBranchEntity {
  final int id;
  final String name;

  PurchaseBranchEntity({required this.id, required this.name});
}

class PurchaseSupplierEntity {
  final int id;
  final String name;

  PurchaseSupplierEntity({required this.id, required this.name});
}

class PurchaseIngredientEntity {
  final int id;
  final String name;

  PurchaseIngredientEntity({required this.id, required this.name});
}

class PurchaseFormDataEntity {
  final List<PurchaseBranchEntity> branches;
  final List<PurchaseSupplierEntity> suppliers;
  final List<PurchaseIngredientEntity> ingredients;

  PurchaseFormDataEntity({
    required this.branches,
    required this.suppliers,
    required this.ingredients,
  });
}
