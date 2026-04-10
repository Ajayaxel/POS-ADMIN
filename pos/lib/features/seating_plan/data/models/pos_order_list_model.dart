import 'package:pos/features/seating_plan/domain/entities/pos_order_list_entity.dart';

class PosOrderListModel extends PosOrderListEntity {
  const PosOrderListModel({
    required super.takeaway,
    required super.dineIn,
    required super.pickUp,
    required super.delivery,
  });

  factory PosOrderListModel.fromJson(Map<String, dynamic> json) {
    return PosOrderListModel(
      takeaway:
          (json['takeaway'] as List?)
              ?.map<PosOrderEntity>((i) => PosOrderModel.fromJson(i))
              .toList() ??
          [],
      dineIn:
          (json['dine_in'] as List?)
              ?.map<PosOrderEntity>((i) => PosOrderModel.fromJson(i))
              .toList() ??
          [],
      pickUp:
          (json['pick_up'] as List?)
              ?.map<PosOrderEntity>((i) => PosOrderModel.fromJson(i))
              .toList() ??
          [],
      delivery:
          (json['delivery'] as List?)
              ?.map<PosOrderEntity>((i) => PosOrderModel.fromJson(i))
              .toList() ??
          [],
    );
  }
}

class PosOrderModel extends PosOrderEntity {
  const PosOrderModel({
    required super.id,
    super.tableId,
    required super.branchId,
    required super.orderType,
    required super.status,
    required super.kitchenStatus,
    required super.total,
    super.referenceNo,
    required super.createdAt,
    required super.items,
  });

  factory PosOrderModel.fromJson(Map<String, dynamic> json) {
    return PosOrderModel(
      id: json['id'],
      tableId: json['table_id'],
      branchId: json['branch_id'],
      orderType: json['order_type'] ?? '',
      status: json['status'] ?? '',
      kitchenStatus: json['kitchen_status'] ?? '',
      total: json['total']?.toString() ?? '0.00',
      referenceNo: json['reference_no'],
      createdAt: json['created_at'] ?? '',
      items:
          (json['items'] as List?)
              ?.map<PosOrderItemEntity>((i) => PosOrderItemModel.fromJson(i))
              .toList() ??
          [],
    );
  }
}

class PosOrderItemModel extends PosOrderItemEntity {
  const PosOrderItemModel({
    required super.id,
    required super.name,
    required super.type,
    required super.quantity,
    required super.unitPrice,
    required super.lineTotal,
  });

  factory PosOrderItemModel.fromJson(Map<String, dynamic> json) {
    return PosOrderItemModel(
      id: json['id'],
      name: json['name'] ?? '',
      type: json['type'] ?? 'item',
      quantity: json['quantity'] ?? 1,
      unitPrice: json['unit_price']?.toString() ?? '0.00',
      lineTotal: json['line_total']?.toString() ?? '0.00',
    );
  }
}
