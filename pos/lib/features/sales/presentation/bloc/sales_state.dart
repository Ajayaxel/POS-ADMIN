import 'package:equatable/equatable.dart';
import 'package:pos/features/sales/domain/entities/order_entity.dart';

abstract class SalesState extends Equatable {
  @override
  List<Object?> get props => [];
}

class SalesInitial extends SalesState {}

class OrdersLoading extends SalesState {}

class OrdersLoadingMore extends SalesState {
  final List<OrderEntity> currentOrders;
  final int page;

  OrdersLoadingMore(this.currentOrders, this.page);

  @override
  List<Object?> get props => [currentOrders, page];
}

class BranchesLoaded extends SalesState {
  final List<BranchEntity> branches;

  BranchesLoaded(this.branches);

  @override
  List<Object?> get props => [branches];
}

class OrdersLoaded extends SalesState {
  final List<OrderEntity> orders;
  final int currentPage;
  final bool hasMore;
  final int total;

  OrdersLoaded({
    required this.orders,
    required this.currentPage,
    required this.hasMore,
    required this.total,
  });

  @override
  List<Object?> get props => [orders, currentPage, hasMore, total];
}

class SalesError extends SalesState {
  final String message;

  SalesError(this.message);

  @override
  List<Object?> get props => [message];
}
