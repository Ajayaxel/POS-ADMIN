import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pos/features/discounts/domain/usecases/get_discounts_usecase.dart';
import 'package:pos/features/discounts/domain/usecases/delete_discount_usecase.dart';
import 'package:pos/features/discounts/domain/usecases/update_discount_usecase.dart';
import 'package:pos/features/discounts/domain/usecases/create_discount_usecase.dart';
import 'package:pos/features/discounts/domain/usecases/get_discount_form_data_usecase.dart';
import 'package:pos/features/discounts/presentation/bloc/discounts_event.dart';
import 'package:pos/features/discounts/presentation/bloc/discounts_state.dart';

class DiscountsBloc extends Bloc<DiscountsEvent, DiscountsState> {
  final GetDiscountsUseCase getDiscountsUseCase;
  final DeleteDiscountUseCase deleteDiscountUseCase;
  final UpdateDiscountUseCase updateDiscountUseCase;
  final CreateDiscountUseCase createDiscountUseCase;
  final GetDiscountFormDataUseCase getDiscountFormDataUseCase;

  DiscountsBloc({
    required this.getDiscountsUseCase,
    required this.deleteDiscountUseCase,
    required this.updateDiscountUseCase,
    required this.createDiscountUseCase,
    required this.getDiscountFormDataUseCase,
  }) : super(DiscountsInitial()) {
    on<GetDiscountsRequested>(_onGetDiscountsRequested);
    on<DeleteDiscountRequested>(_onDeleteDiscountRequested);
    on<UpdateDiscountRequested>(_onUpdateDiscountRequested);
    on<CreateDiscountRequested>(_onCreateDiscountRequested);
    on<GetDiscountFormDataRequested>(_onGetDiscountFormDataRequested);
  }

  Future<void> _onGetDiscountsRequested(
    GetDiscountsRequested event,
    Emitter<DiscountsState> emit,
  ) async {
    emit(DiscountsLoading());

    final result = await getDiscountsUseCase(event.uniqueId);

    result.fold(
      (failure) => emit(DiscountsError(failure.message)),
      (discounts) => emit(DiscountsLoaded(discounts)),
    );
  }

  Future<void> _onDeleteDiscountRequested(
    DeleteDiscountRequested event,
    Emitter<DiscountsState> emit,
  ) async {
    final result = await deleteDiscountUseCase(
      event.uniqueId,
      event.discountId,
    );

    result.fold((failure) => emit(DiscountsError(failure.message)), (_) {
      emit(DiscountDeleted());
      add(GetDiscountsRequested(event.uniqueId)); // Refresh list
    });
  }

  Future<void> _onUpdateDiscountRequested(
    UpdateDiscountRequested event,
    Emitter<DiscountsState> emit,
  ) async {
    final result = await updateDiscountUseCase(
      event.uniqueId,
      event.discountId,
      event.body,
    );

    result.fold((failure) => emit(DiscountsError(failure.message)), (_) {
      emit(DiscountUpdated());
      add(GetDiscountsRequested(event.uniqueId)); // Refresh list
    });
  }

  Future<void> _onCreateDiscountRequested(
    CreateDiscountRequested event,
    Emitter<DiscountsState> emit,
  ) async {
    final result = await createDiscountUseCase(event.uniqueId, event.body);

    result.fold((failure) => emit(DiscountsError(failure.message)), (_) {
      emit(DiscountCreated());
      add(GetDiscountsRequested(event.uniqueId)); // Refresh list
    });
  }

  Future<void> _onGetDiscountFormDataRequested(
    GetDiscountFormDataRequested event,
    Emitter<DiscountsState> emit,
  ) async {
    final result = await getDiscountFormDataUseCase(event.uniqueId);

    result.fold(
      (failure) => emit(DiscountsError(failure.message)),
      (formData) => emit(FormDataLoaded(formData)),
    );
  }
}
