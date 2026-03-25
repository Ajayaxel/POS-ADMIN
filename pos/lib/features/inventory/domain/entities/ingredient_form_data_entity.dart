import 'package:pos/features/inventory/domain/entities/unit_entity.dart';

class IngredientBranchEntity {
  final int id;
  final String name;

  IngredientBranchEntity({required this.id, required this.name});
}

class IngredientFormDataEntity {
  final List<IngredientBranchEntity> branches;
  final List<UnitEntity> units;

  IngredientFormDataEntity({required this.branches, required this.units});
}
