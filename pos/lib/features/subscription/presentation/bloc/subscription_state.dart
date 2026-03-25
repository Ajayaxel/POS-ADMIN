import 'package:equatable/equatable.dart';
import 'package:pos/features/subscription/domain/entities/subscription_plan_entity.dart';

abstract class SubscriptionState extends Equatable {
  @override
  List<Object?> get props => [];
}

class SubscriptionInitial extends SubscriptionState {}

class SubscriptionLoading extends SubscriptionState {}

class SubscriptionPlansLoaded extends SubscriptionState {
  final List<SubscriptionPlanEntity> plans;

  SubscriptionPlansLoaded(this.plans);

  @override
  List<Object?> get props => [plans];
}

class SubscriptionError extends SubscriptionState {
  final String message;

  SubscriptionError(this.message);

  @override
  List<Object?> get props => [message];
}
