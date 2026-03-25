import 'package:pos/features/inventory/data/models/unit_model.dart';
import 'package:pos/features/inventory/domain/entities/ingredient_form_data_entity.dart';

class IngredientBranchModel extends IngredientBranchEntity {
  IngredientBranchModel({required super.id, required super.name});

  factory IngredientBranchModel.fromJson(Map<String, dynamic> json) {
    return IngredientBranchModel(id: json['id'] ?? 0, name: json['name'] ?? '');
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name};
  }
}

class IngredientFormDataModel extends IngredientFormDataEntity {
  IngredientFormDataModel({
    required List<IngredientBranchModel> super.branches,
    required List<UnitModel> super.units,
  });

  factory IngredientFormDataModel.fromJson(Map<String, dynamic> json) {
    return IngredientFormDataModel(
      branches:
          (json['branches'] as List?)
              ?.map((e) => IngredientBranchModel.fromJson(e))
              .toList() ??
          [],
      units:
          (json['units'] as List?)
              ?.map((e) => UnitModel.fromJson(e))
              .toList() ??
          [],
    );
  }
}
