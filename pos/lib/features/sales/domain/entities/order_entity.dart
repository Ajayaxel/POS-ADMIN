import 'package:equatable/equatable.dart';

class OrderEntity extends Equatable {
  final int id;
  final int? tableId;
  final int userId;
  final int? branchId;
  final String orderType;
  final String status;
  final String kitchenStatus;
  final String? customerName;
  final String? customerPhone;
  final String? customerAddress;
  final String subtotal;
  final String taxAmount;
  final String total;
  final String? paymentMethod;
  final String? paymentStatus;
  final String referenceNo;
  final String? notes;
  final DateTime createdAt;
  final BranchEntity? branch;
  final UserEntity? user;
  final String? cashierName;

  const OrderEntity({
    required this.id,
    this.tableId,
    required this.userId,
    this.branchId,
    required this.orderType,
    required this.status,
    required this.kitchenStatus,
    this.customerName,
    this.customerPhone,
    this.customerAddress,
    required this.subtotal,
    required this.taxAmount,
    required this.total,
    this.paymentMethod,
    this.paymentStatus,
    required this.referenceNo,
    this.notes,
    required this.createdAt,
    this.branch,
    this.user,
    this.cashierName,
  });

  @override
  List<Object?> get props => [
    id,
    tableId,
    userId,
    branchId,
    orderType,
    status,
    kitchenStatus,
    customerName,
    customerPhone,
    customerAddress,
    subtotal,
    taxAmount,
    total,
    paymentMethod,
    paymentStatus,
    referenceNo,
    notes,
    createdAt,
    branch,
    user,
    cashierName,
  ];
}

class BranchEntity extends Equatable {
  final int id;
  final String name;
  final String? email;
  final String? phone;
  final String? address;

  const BranchEntity({
    required this.id,
    required this.name,
    this.email,
    this.phone,
    this.address,
  });

  @override
  List<Object?> get props => [id, name, email, phone, address];
}

class UserEntity extends Equatable {
  final int id;
  final String name;
  final String email;

  const UserEntity({required this.id, required this.name, required this.email});

  @override
  List<Object?> get props => [id, name, email];
}

class PaginatedOrdersEntity extends Equatable {
  final List<OrderEntity> orders;
  final int currentPage;
  final int lastPage;
  final int total;

  const PaginatedOrdersEntity({
    required this.orders,
    required this.currentPage,
    required this.lastPage,
    required this.total,
  });

  @override
  List<Object?> get props => [orders, currentPage, lastPage, total];
}
