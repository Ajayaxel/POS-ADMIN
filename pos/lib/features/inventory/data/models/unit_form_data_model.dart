import 'package:pos/features/inventory/domain/entities/unit_form_data_entity.dart';

class UnitTypeModel extends UnitTypeEntity {
  UnitTypeModel({required super.label, required super.value});

  factory UnitTypeModel.fromJson(Map<String, dynamic> json) {
    return UnitTypeModel(
      label: json['label'] ?? '',
      value: json['value'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'label': label, 'value': value};
  }
}

class UnitFormDataModel extends UnitFormDataEntity {
  UnitFormDataModel({required List<UnitTypeModel> super.types});

  factory UnitFormDataModel.fromJson(Map<String, dynamic> json) {
    return UnitFormDataModel(
      types:
          (json['types'] as List?)
              ?.map((e) => UnitTypeModel.fromJson(e))
              .toList() ??
          [],
    );
  }
}
