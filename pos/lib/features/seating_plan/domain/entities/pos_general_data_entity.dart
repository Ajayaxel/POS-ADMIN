import 'package:equatable/equatable.dart';

class PosGeneralDataEntity extends Equatable {
  final List<PosOrderTypeEntity> orderTypes;
  final List<PosPaymentMethodEntity> paymentMethods;
  final List<dynamic> discounts;
  final List<PosSessionEntity> posSessions;
  final List<PosWaiterEntity> waiters;
  final List<PosMenuEntity> menus;

  const PosGeneralDataEntity({
    required this.orderTypes,
    required this.paymentMethods,
    required this.discounts,
    required this.posSessions,
    required this.waiters,
    required this.menus,
  });

  @override
  List<Object?> get props => [
    orderTypes,
    paymentMethods,
    discounts,
    posSessions,
    waiters,
    menus,
  ];
}

class PosOrderTypeEntity extends Equatable {
  final String name;
  final String value;

  const PosOrderTypeEntity({required this.name, required this.value});

  @override
  List<Object?> get props => [name, value];
}

class PosPaymentMethodEntity extends Equatable {
  final String name;
  final String value;

  const PosPaymentMethodEntity({required this.name, required this.value});

  @override
  List<Object?> get props => [name, value];
}

class PosSessionEntity extends Equatable {
  final int id;
  final int branchId;
  final int posRegisterId;
  final String openingFloat;
  final String? status;
  final String openedAt;

  const PosSessionEntity({
    required this.id,
    required this.branchId,
    required this.posRegisterId,
    required this.openingFloat,
    this.status,
    required this.openedAt,
  });

  @override
  List<Object?> get props => [
    id,
    branchId,
    posRegisterId,
    openingFloat,
    status,
    openedAt,
  ];
}

class PosWaiterEntity extends Equatable {
  final int id;
  final String name;
  final String? email;
  final String status;

  const PosWaiterEntity({
    required this.id,
    required this.name,
    this.email,
    required this.status,
  });

  @override
  List<Object?> get props => [id, name, email, status];
}

class PosMenuEntity extends Equatable {
  final int id;
  final String name;
  final String? imageUrl;

  const PosMenuEntity({required this.id, required this.name, this.imageUrl});

  @override
  List<Object?> get props => [id, name, imageUrl];
}
