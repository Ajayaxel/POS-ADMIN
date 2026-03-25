import 'package:equatable/equatable.dart';
import 'package:pos/features/discounts/domain/entities/discount_entity.dart';

import 'package:pos/features/discounts/domain/entities/discount_form_data_entity.dart';

abstract class DiscountsState extends Equatable {
  const DiscountsState();

  @override
  List<Object?> get props => [];
}

class DiscountsInitial extends DiscountsState {}

class DiscountsLoading extends DiscountsState {}

class DiscountsLoaded extends DiscountsState {
  final List<DiscountEntity> discounts;

  const DiscountsLoaded(this.discounts);

  @override
  List<Object?> get props => [discounts];
}

class DiscountsError extends DiscountsState {
  final String message;

  const DiscountsError(this.message);

  @override
  List<Object?> get props => [message];
}

class DiscountDeleted extends DiscountsState {}

class DiscountUpdated extends DiscountsState {}

class DiscountCreated extends DiscountsState {}

class FormDataLoaded extends DiscountsState {
  final DiscountFormDataEntity formData;

  const FormDataLoaded(this.formData);

  @override
  List<Object?> get props => [formData];
}
