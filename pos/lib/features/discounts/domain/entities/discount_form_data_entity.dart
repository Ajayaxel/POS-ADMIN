import 'package:equatable/equatable.dart';

class DiscountFormDataEntity extends Equatable {
  final List<LabelValueOption> scopes;
  final List<LabelValueOption> types;
  final List<BranchOption> branches;
  final List<CategoryOption> categories;
  final List<ProductOption> products;
  final List<OrderTypeOption> orderTypes;
  final List<AvailableDayOption> availableDays;

  const DiscountFormDataEntity({
    required this.scopes,
    required this.types,
    required this.branches,
    required this.categories,
    required this.products,
    required this.orderTypes,
    required this.availableDays,
  });

  @override
  List<Object?> get props => [
        scopes,
        types,
        branches,
        categories,
        products,
        orderTypes,
        availableDays,
      ];
}

class LabelValueOption extends Equatable {
  final String label;
  final String value;

  const LabelValueOption({required this.label, required this.value});

  @override
  List<Object?> get props => [label, value];
}

class BranchOption extends Equatable {
  final int id;
  final String name;

  const BranchOption({required this.id, required this.name});

  @override
  List<Object?> get props => [id, name];
}

class CategoryOption extends Equatable {
  final int id;
  final String name;

  const CategoryOption({required this.id, required this.name});

  @override
  List<Object?> get props => [id, name];
}

class ProductOption extends Equatable {
  final int id;
  final String name;

  const ProductOption({required this.id, required this.name});

  @override
  List<Object?> get props => [id, name];
}

class OrderTypeOption extends Equatable {
  final String name;
  final String value;

  const OrderTypeOption({required this.name, required this.value});

  @override
  List<Object?> get props => [name, value];
}

class AvailableDayOption extends Equatable {
  final String name;
  final String value;

  const AvailableDayOption({required this.name, required this.value});

  @override
  List<Object?> get props => [name, value];
}
