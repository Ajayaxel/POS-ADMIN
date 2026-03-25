import 'package:equatable/equatable.dart';

abstract class SubscriptionEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class GetSubscriptionPlansRequested extends SubscriptionEvent {
  final String uniqueId;

  GetSubscriptionPlansRequested(this.uniqueId);

  @override
  List<Object?> get props => [uniqueId];
}
