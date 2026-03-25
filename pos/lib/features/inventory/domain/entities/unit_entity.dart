import 'package:equatable/equatable.dart';

class UnitEntity extends Equatable {
  final int id;
  final String name;
  final String? shortName;
  final String? precision;
  final String? symbol;
  final String? type;
  final bool isActive;

  const UnitEntity({
    required this.id,
    required this.name,
    this.shortName,
    this.precision,
    this.symbol,
    this.type,
    this.isActive = true,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    shortName,
    precision,
    symbol,
    type,
    isActive,
  ];
}
