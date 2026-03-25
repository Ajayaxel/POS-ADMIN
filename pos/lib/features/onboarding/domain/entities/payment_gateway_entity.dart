import 'package:equatable/equatable.dart';

class PaymentGatewayEntity extends Equatable {
  final String name;
  final String value;

  const PaymentGatewayEntity({required this.name, required this.value});

  @override
  List<Object?> get props => [name, value];
}
