import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pos/features/sales/domain/usecases/get_orders_usecase.dart';
import 'package:pos/features/sales/domain/usecases/get_branches_usecase.dart';
import 'package:pos/features/sales/presentation/bloc/sales_event.dart';
import 'package:pos/features/sales/presentation/bloc/sales_state.dart';
import 'package:pos/features/sales/domain/entities/order_entity.dart';

class SalesBloc extends Bloc<SalesEvent, SalesState> {
  final GetOrdersUseCase getOrdersUseCase;
  final GetBranchesUseCase getBranchesUseCase;

  SalesBloc({required this.getOrdersUseCase, required this.getBranchesUseCase})
    : super(SalesInitial()) {
    on<GetOrdersRequested>(_onGetOrdersRequested);
    on<GetBranchesRequested>(_onGetBranchesRequested);
  }

  Future<void> _onGetBranchesRequested(
    GetBranchesRequested event,
    Emitter<SalesState> emit,
  ) async {
    final result = await getBranchesUseCase.execute(event.uniqueId);

    result.fold(
      (failure) => emit(SalesError(failure.message)),
      (branches) => emit(BranchesLoaded(branches)),
    );
  }

  Future<void> _onGetOrdersRequested(
    GetOrdersRequested event,
    Emitter<SalesState> emit,
  ) async {
    List<OrderEntity> currentOrders = [];
    if (event.isLoadMore && state is OrdersLoaded) {
      currentOrders = (state as OrdersLoaded).orders;
      emit(OrdersLoadingMore(currentOrders, event.page));
    } else {
      emit(OrdersLoading());
    }

    final result = await getOrdersUseCase.execute(
      event.uniqueId,
      branchId: event.branchId,
      page: event.page,
    );

    result.fold((failure) => emit(SalesError(failure.message)), (
      paginatedData,
    ) {
      final newOrders = event.isLoadMore
          ? [...currentOrders, ...paginatedData.orders]
          : paginatedData.orders;

      emit(
        OrdersLoaded(
          orders: newOrders,
          currentPage: paginatedData.currentPage,
          hasMore: paginatedData.currentPage < paginatedData.lastPage,
          total: paginatedData.total,
        ),
      );
    });
  }
}
