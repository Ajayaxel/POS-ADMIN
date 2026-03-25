import 'package:equatable/equatable.dart';

class PurchaseItemEntity extends Equatable {
  final int ingredientId;
  final num quantity;
  final num unitCost;
  final num taxAmount;
  final num discountAmount;

  const PurchaseItemEntity({
    required this.ingredientId,
    required this.quantity,
    required this.unitCost,
    required this.taxAmount,
    required this.discountAmount,
  });

  @override
  List<Object?> get props => [
    ingredientId,
    quantity,
    unitCost,
    taxAmount,
    discountAmount,
  ];
}
