import 'package:pos/features/inventory/domain/entities/supplier_form_data_entity.dart';

class SupplierBranchModel extends SupplierBranchEntity {
  SupplierBranchModel({required super.id, required super.name});

  factory SupplierBranchModel.fromJson(Map<String, dynamic> json) {
    return SupplierBranchModel(id: json['id'] ?? 0, name: json['name'] ?? '');
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name};
  }
}

class SupplierFormDataModel extends SupplierFormDataEntity {
  SupplierFormDataModel({required List<SupplierBranchModel> super.branches});

  factory SupplierFormDataModel.fromJson(Map<String, dynamic> json) {
    return SupplierFormDataModel(
      branches:
          (json['branches'] as List?)
              ?.map((e) => SupplierBranchModel.fromJson(e))
              .toList() ??
          [],
    );
  }
}
