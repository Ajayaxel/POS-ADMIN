import 'package:equatable/equatable.dart';

class OptionParams extends Equatable {
  final int? id;
  final String name;
  final int branchId;
  final String type;
  final bool required;
  final List<OptionValueParams> values;

  const OptionParams({
    this.id,
    required this.name,
    required this.branchId,
    required this.type,
    required this.required,
    required this.values,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'branch_id': branchId,
      'type': type,
      'required': required,
      'values': values.map((v) => v.toJson()).toList(),
    };
  }

  @override
  List<Object?> get props => [id, name, branchId, type, required, values];
}

class OptionValueParams extends Equatable {
  final String label;
  final double price;
  final String priceType;
  final int currencyId;

  const OptionValueParams({
    required this.label,
    required this.price,
    required this.priceType,
    required this.currencyId,
  });

  Map<String, dynamic> toJson() {
    return {
      'label': label,
      'price': price,
      'price_type': priceType,
      'currency_id': currencyId,
    };
  }

  @override
  List<Object?> get props => [label, price, priceType, currencyId];
}
