import 'package:pos/features/subscription/domain/entities/subscription_plan_entity.dart';

class PlanFeatureModel extends PlanFeatureEntity {
  const PlanFeatureModel({
    required super.id,
    required super.planId,
    required super.feature,
  });

  factory PlanFeatureModel.fromJson(Map<String, dynamic> json) {
    return PlanFeatureModel(
      id: json['id'],
      planId: json['plan_id'],
      feature: json['feature'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'plan_id': planId, 'feature': feature};
  }
}

class SubscriptionPlanModel extends SubscriptionPlanEntity {
  const SubscriptionPlanModel({
    required super.id,
    required super.name,
    required super.price,
    required super.currency,
    required super.billingCycle,
    required super.durationDays,
    required super.isRecommended,
    required super.features,
  });

  factory SubscriptionPlanModel.fromJson(Map<String, dynamic> json) {
    return SubscriptionPlanModel(
      id: json['id'],
      name: json['name'],
      price: json['price'],
      currency: json['currency'],
      billingCycle: json['billing_cycle'],
      durationDays: json['duration_days'],
      isRecommended: json['is_recommended'] == 1,
      features: (json['features'] as List)
          .map((f) => PlanFeatureModel.fromJson(f))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'currency': currency,
      'billing_cycle': billingCycle,
      'duration_days': durationDays,
      'is_recommended': isRecommended ? 1 : 0,
      'features': features
          .map((f) => (f as PlanFeatureModel).toJson())
          .toList(),
    };
  }
}
