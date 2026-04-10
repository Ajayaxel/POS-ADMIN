import 'package:equatable/equatable.dart';

class PosOrderListEntity extends Equatable {
  final List<PosOrderEntity> takeaway;
  final List<PosOrderEntity> dineIn;
  final List<PosOrderEntity> pickUp;
  final List<PosOrderEntity> delivery;

  const PosOrderListEntity({
    required this.takeaway,
    required this.dineIn,
    required this.pickUp,
    required this.delivery,
  });

  @override
  List<Object?> get props => [takeaway, dineIn, pickUp, delivery];
}

class PosOrderEntity extends Equatable {
  final int id;
  final int? tableId;
  final int branchId;
  final String orderType;
  final String status;
  final String kitchenStatus;
  final String total;
  final String? referenceNo;
  final String createdAt;
  final List<PosOrderItemEntity> items;

  const PosOrderEntity({
    required this.id,
    this.tableId,
    required this.branchId,
    required this.orderType,
    required this.status,
    required this.kitchenStatus,
    required this.total,
    this.referenceNo,
    required this.createdAt,
    required this.items,
  });

  @override
  List<Object?> get props => [
    id,
    tableId,
    branchId,
    orderType,
    status,
    kitchenStatus,
    total,
    referenceNo,
    createdAt,
    items,
  ];
}

class PosOrderItemEntity extends Equatable {
  final int id;
  final String name;
  final String type;
  final int quantity;
  final String unitPrice;
  final String lineTotal;

  const PosOrderItemEntity({
    required this.id,
    required this.name,
    required this.type,
    required this.quantity,
    required this.unitPrice,
    required this.lineTotal,
  });

  @override
  List<Object?> get props => [id, name, type, quantity, unitPrice, lineTotal];
}
