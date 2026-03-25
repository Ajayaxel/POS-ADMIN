import 'package:pos/features/onboarding/domain/entities/payment_gateway_entity.dart';

class PaymentGatewayModel extends PaymentGatewayEntity {
  const PaymentGatewayModel({required super.name, required super.value});

  factory PaymentGatewayModel.fromJson(Map<String, dynamic> json) {
    return PaymentGatewayModel(
      name: json['name'] ?? '',
      value: json['value'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'name': name, 'value': value};
  }
}
