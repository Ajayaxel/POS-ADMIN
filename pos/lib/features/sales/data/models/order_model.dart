import 'package:pos/features/sales/domain/entities/order_entity.dart';

class OrderModel extends OrderEntity {
  const OrderModel({
    required super.id,
    super.tableId,
    required super.userId,
    super.branchId,
    required super.orderType,
    required super.status,
    required super.kitchenStatus,
    super.customerName,
    super.customerPhone,
    super.customerAddress,
    required super.subtotal,
    required super.taxAmount,
    required super.total,
    super.paymentMethod,
    super.paymentStatus,
    required super.referenceNo,
    super.notes,
    required super.createdAt,
    super.branch,
    super.user,
    super.cashierName,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'],
      tableId: json['table_id'],
      userId: json['user_id'],
      branchId: json['branch_id'],
      orderType: json['order_type'] ?? '',
      status: json['status'] ?? '',
      kitchenStatus: json['kitchen_status'] ?? '',
      customerName: json['customer_name'],
      customerPhone: json['customer_phone'],
      customerAddress: json['customer_address'],
      subtotal: json['subtotal']?.toString() ?? '0.00',
      taxAmount: json['tax_amount']?.toString() ?? '0.00',
      total: json['total']?.toString() ?? '0.00',
      paymentMethod: json['payment_method'],
      paymentStatus: json['payment_status'],
      referenceNo: json['reference_no'] ?? '',
      notes: json['notes'],
      createdAt: DateTime.parse(json['created_at']),
      branch: json['branch'] != null
          ? BranchModel.fromJson(json['branch'])
          : null,
      user: json['user'] != null ? UserModel.fromJson(json['user']) : null,
      cashierName: json['user']?['name'],
    );
  }
}

class BranchModel extends BranchEntity {
  const BranchModel({
    required super.id,
    required super.name,
    super.email,
    super.phone,
    super.address,
  });

  factory BranchModel.fromJson(Map<String, dynamic> json) {
    return BranchModel(
      id: json['id'],
      name: json['name'] ?? '',
      email: json['email'],
      phone: json['phone'],
      address: json['address'],
    );
  }
}

class UserModel extends UserEntity {
  const UserModel({
    required super.id,
    required super.name,
    required super.email,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      name: json['name'] ?? '',
      email: json['email'] ?? '',
    );
  }
}

class PaginatedOrdersModel extends PaginatedOrdersEntity {
  const PaginatedOrdersModel({
    required super.orders,
    required super.currentPage,
    required super.lastPage,
    required super.total,
  });

  factory PaginatedOrdersModel.fromJson(Map<String, dynamic> json) {
    return PaginatedOrdersModel(
      orders: (json['data'] as List)
          .map((e) => OrderModel.fromJson(e))
          .toList(),
      currentPage: json['current_page'] ?? 1,
      lastPage: json['last_page'] ?? 1,
      total: json['total'] ?? 0,
    );
  }
}
