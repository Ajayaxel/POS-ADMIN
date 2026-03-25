import 'package:equatable/equatable.dart';

class MenuFormDataEntity extends Equatable {
  final List<BranchEntity> branches;
  final List<MenuTypeEntity> types;
  final List<String> priceTypes;

  const MenuFormDataEntity({
    required this.branches,
    required this.types,
    required this.priceTypes,
  });

  @override
  List<Object?> get props => [branches, types, priceTypes];
}

class BranchEntity extends Equatable {
  final int id;
  final String name;

  const BranchEntity({required this.id, required this.name});

  @override
  List<Object?> get props => [id, name];
}

class MenuTypeEntity extends Equatable {
  final String label;
  final String value;

  const MenuTypeEntity({required this.label, required this.value});

  @override
  List<Object?> get props => [label, value];
}
