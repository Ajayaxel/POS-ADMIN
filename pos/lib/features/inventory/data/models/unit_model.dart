import 'package:pos/features/inventory/domain/entities/unit_entity.dart';

class UnitModel extends UnitEntity {
  const UnitModel({
    required super.id,
    required super.name,
    super.shortName,
    super.precision,
    super.symbol,
    super.type,
    super.isActive = true,
  });

  factory UnitModel.fromJson(Map<String, dynamic> json) {
    return UnitModel(
      id: json['id'],
      name: json['name'],
      shortName: json['short_name'],
      precision: json['precision']?.toString(),
      symbol: json['symbol']?.toString(),
      type: json['type']?.toString(),
      isActive: json['is_active'] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'short_name': shortName,
      'precision': precision,
      'symbol': symbol,
      'type': type,
      'is_active': isActive,
    };
  }
}
