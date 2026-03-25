class UnitTypeEntity {
  final String label;
  final String value;

  UnitTypeEntity({required this.label, required this.value});
}

class UnitFormDataEntity {
  final List<UnitTypeEntity> types;

  UnitFormDataEntity({required this.types});
}
