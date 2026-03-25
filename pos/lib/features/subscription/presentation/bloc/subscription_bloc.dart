import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pos/features/subscription/domain/usecases/get_subscription_plans_usecase.dart';
import 'package:pos/features/subscription/presentation/bloc/subscription_event.dart';
import 'package:pos/features/subscription/presentation/bloc/subscription_state.dart';

class SubscriptionBloc extends Bloc<SubscriptionEvent, SubscriptionState> {
  final GetSubscriptionPlansUseCase getSubscriptionPlansUseCase;

  SubscriptionBloc({required this.getSubscriptionPlansUseCase})
    : super(SubscriptionInitial()) {
    on<GetSubscriptionPlansRequested>(_onGetSubscriptionPlansRequested);
  }

  Future<void> _onGetSubscriptionPlansRequested(
    GetSubscriptionPlansRequested event,
    Emitter<SubscriptionState> emit,
  ) async {
    emit(SubscriptionLoading());

    final result = await getSubscriptionPlansUseCase.execute(event.uniqueId);

    result.fold(
      (failure) => emit(SubscriptionError(failure.message)),
      (plans) => emit(SubscriptionPlansLoaded(plans)),
    );
  }
}
