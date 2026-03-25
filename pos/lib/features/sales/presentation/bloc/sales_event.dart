import 'package:equatable/equatable.dart';

abstract class SalesEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class GetOrdersRequested extends SalesEvent {
  final String uniqueId;
  final int branchId;
  final int page;
  final bool isLoadMore;

  GetOrdersRequested({
    required this.uniqueId,
    required this.branchId,
    this.page = 1,
    this.isLoadMore = false,
  });

  @override
  List<Object?> get props => [uniqueId, branchId, page, isLoadMore];
}

class GetBranchesRequested extends SalesEvent {
  final String uniqueId;

  GetBranchesRequested(this.uniqueId);

  @override
  List<Object?> get props => [uniqueId];
}
