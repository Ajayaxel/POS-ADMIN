import 'package:pos/features/inventory/domain/entities/purchase_form_data_entity.dart';

class PurchaseBranchModel extends PurchaseBranchEntity {
  PurchaseBranchModel({required super.id, required super.name});

  factory PurchaseBranchModel.fromJson(Map<String, dynamic> json) {
    return PurchaseBranchModel(id: json['id'] ?? 0, name: json['name'] ?? '');
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name};
  }
}

class PurchaseSupplierModel extends PurchaseSupplierEntity {
  PurchaseSupplierModel({required super.id, required super.name});

  factory PurchaseSupplierModel.fromJson(Map<String, dynamic> json) {
    return PurchaseSupplierModel(id: json['id'] ?? 0, name: json['name'] ?? '');
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name};
  }
}

class PurchaseIngredientModel extends PurchaseIngredientEntity {
  PurchaseIngredientModel({required super.id, required super.name});

  factory PurchaseIngredientModel.fromJson(Map<String, dynamic> json) {
    return PurchaseIngredientModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name};
  }
}

class PurchaseFormDataModel extends PurchaseFormDataEntity {
  PurchaseFormDataModel({
    required List<PurchaseBranchModel> super.branches,
    required List<PurchaseSupplierModel> super.suppliers,
    required List<PurchaseIngredientModel> super.ingredients,
  });

  factory PurchaseFormDataModel.fromJson(Map<String, dynamic> json) {
    return PurchaseFormDataModel(
      branches:
          (json['branches'] as List?)
              ?.map((e) => PurchaseBranchModel.fromJson(e))
              .toList() ??
          [],
      suppliers:
          (json['suppliers'] as List?)
              ?.map((e) => PurchaseSupplierModel.fromJson(e))
              .toList() ??
          [],
      ingredients:
          (json['ingredients'] as List?)
              ?.map((e) => PurchaseIngredientModel.fromJson(e))
              .toList() ??
          [],
    );
  }
}
