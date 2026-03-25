import 'package:pos/features/discounts/domain/entities/discount_form_data_entity.dart';

class DiscountFormDataModel extends DiscountFormDataEntity {
  const DiscountFormDataModel({
    required super.scopes,
    required super.types,
    required super.branches,
    required super.categories,
    required super.products,
    required super.orderTypes,
    required super.availableDays,
  });

  factory DiscountFormDataModel.fromJson(Map<String, dynamic> json) {
    return DiscountFormDataModel(
      scopes: (json['scopes'] as List? ?? [])
          .map((e) => LabelValueOptionModel.fromJson(e))
          .toList(),
      types: (json['types'] as List? ?? [])
          .map((e) => LabelValueOptionModel.fromJson(e))
          .toList(),
      branches: (json['branches'] as List? ?? [])
          .map((e) => BranchOptionModel.fromJson(e))
          .toList(),
      categories: (json['categories'] as List? ?? [])
          .map((e) => CategoryOptionModel.fromJson(e))
          .toList(),
      products: (json['products'] as List? ?? [])
          .map((e) => ProductOptionModel.fromJson(e))
          .toList(),
      orderTypes: (json['orderTypes'] as List? ?? [])
          .map((e) => OrderTypeOptionModel.fromJson(e))
          .toList(),
      availableDays: (json['availableDays'] as List? ?? [])
          .map((e) => AvailableDayOptionModel.fromJson(e))
          .toList(),
    );
  }
}

class LabelValueOptionModel extends LabelValueOption {
  const LabelValueOptionModel({required super.label, required super.value});

  factory LabelValueOptionModel.fromJson(Map<String, dynamic> json) {
    return LabelValueOptionModel(
      label: json['label'] ?? '',
      value: json['value'] ?? '',
    );
  }
}

class BranchOptionModel extends BranchOption {
  const BranchOptionModel({required super.id, required super.name});

  factory BranchOptionModel.fromJson(Map<String, dynamic> json) {
    return BranchOptionModel(
      id: json['id'],
      name: json['name'] ?? '',
    );
  }
}

class CategoryOptionModel extends CategoryOption {
  const CategoryOptionModel({required super.id, required super.name});

  factory CategoryOptionModel.fromJson(Map<String, dynamic> json) {
    return CategoryOptionModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
    );
  }
}

class ProductOptionModel extends ProductOption {
  const ProductOptionModel({required super.id, required super.name});

  factory ProductOptionModel.fromJson(Map<String, dynamic> json) {
    return ProductOptionModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
    );
  }
}

class OrderTypeOptionModel extends OrderTypeOption {
  const OrderTypeOptionModel({required super.name, required super.value});

  factory OrderTypeOptionModel.fromJson(Map<String, dynamic> json) {
    return OrderTypeOptionModel(
      name: json['name'] ?? '',
      value: json['value'] ?? '',
    );
  }
}

class AvailableDayOptionModel extends AvailableDayOption {
  const AvailableDayOptionModel({required super.name, required super.value});

  factory AvailableDayOptionModel.fromJson(Map<String, dynamic> json) {
    return AvailableDayOptionModel(
      name: json['name'] ?? '',
      value: json['value'] ?? '',
    );
  }
}
