import 'package:equatable/equatable.dart';

abstract class DiscountsEvent extends Equatable {
  const DiscountsEvent();

  @override
  List<Object?> get props => [];
}

class GetDiscountsRequested extends DiscountsEvent {
  final String uniqueId;

  const GetDiscountsRequested(this.uniqueId);

  @override
  List<Object?> get props => [uniqueId];
}

class DeleteDiscountRequested extends DiscountsEvent {
  final String uniqueId;
  final int discountId;

  const DeleteDiscountRequested(this.uniqueId, this.discountId);

  @override
  List<Object?> get props => [uniqueId, discountId];
}

class UpdateDiscountRequested extends DiscountsEvent {
  final String uniqueId;
  final int discountId;
  final Map<String, dynamic> body;

  const UpdateDiscountRequested({
    required this.uniqueId,
    required this.discountId,
    required this.body,
  });

  @override
  List<Object?> get props => [uniqueId, discountId, body];
}

class CreateDiscountRequested extends DiscountsEvent {
  final String uniqueId;
  final Map<String, dynamic> body;

  const CreateDiscountRequested({
    required this.uniqueId,
    required this.body,
  });

  @override
  List<Object?> get props => [uniqueId, body];
}

class GetDiscountFormDataRequested extends DiscountsEvent {
  final String uniqueId;

  const GetDiscountFormDataRequested(this.uniqueId);

  @override
  List<Object?> get props => [uniqueId];
}
