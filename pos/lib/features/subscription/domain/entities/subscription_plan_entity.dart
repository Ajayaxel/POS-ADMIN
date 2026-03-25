import 'package:equatable/equatable.dart';

class PlanFeatureEntity extends Equatable {
  final int id;
  final int planId;
  final String feature;

  const PlanFeatureEntity({
    required this.id,
    required this.planId,
    required this.feature,
  });

  @override
  List<Object?> get props => [id, planId, feature];
}

class SubscriptionPlanEntity extends Equatable {
  final int id;
  final String name;
  final String price;
  final String currency;
  final String billingCycle;
  final int durationDays;
  final bool isRecommended;
  final List<PlanFeatureEntity> features;

  const SubscriptionPlanEntity({
    required this.id,
    required this.name,
    required this.price,
    required this.currency,
    required this.billingCycle,
    required this.durationDays,
    required this.isRecommended,
    required this.features,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    price,
    currency,
    billingCycle,
    durationDays,
    isRecommended,
    features,
  ];
}
