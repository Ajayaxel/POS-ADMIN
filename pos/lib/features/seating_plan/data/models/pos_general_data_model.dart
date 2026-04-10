import 'package:pos/features/seating_plan/domain/entities/pos_general_data_entity.dart';

class PosGeneralDataModel extends PosGeneralDataEntity {
  const PosGeneralDataModel({
    required super.orderTypes,
    required super.paymentMethods,
    required super.discounts,
    required super.posSessions,
    required super.waiters,
    required super.menus,
  });

  factory PosGeneralDataModel.fromJson(Map<String, dynamic> json) {
    return PosGeneralDataModel(
      orderTypes:
          (json['order_types'] as List?)
              ?.map<PosOrderTypeEntity>((i) => PosOrderTypeModel.fromJson(i))
              .toList() ??
          [],
      paymentMethods:
          (json['payment_methods'] as List?)
              ?.map<PosPaymentMethodEntity>(
                (i) => PosPaymentMethodModel.fromJson(i),
              )
              .toList() ??
          [],
      discounts: json['discounts'] ?? [],
      posSessions:
          (json['pos_sessions'] as List?)
              ?.map<PosSessionEntity>((i) => PosSessionModel.fromJson(i))
              .toList() ??
          [],
      waiters:
          (json['waiters'] as List?)
              ?.map<PosWaiterEntity>((i) => PosWaiterModel.fromJson(i))
              .toList() ??
          [],
      menus:
          (json['menus'] as List?)
              ?.map<PosMenuEntity>((i) => PosMenuModel.fromJson(i))
              .toList() ??
          [],
    );
  }
}

class PosOrderTypeModel extends PosOrderTypeEntity {
  const PosOrderTypeModel({required super.name, required super.value});

  factory PosOrderTypeModel.fromJson(Map<String, dynamic> json) {
    return PosOrderTypeModel(
      name: json['name'] ?? '',
      value: json['value'] ?? '',
    );
  }
}

class PosPaymentMethodModel extends PosPaymentMethodEntity {
  const PosPaymentMethodModel({required super.name, required super.value});

  factory PosPaymentMethodModel.fromJson(Map<String, dynamic> json) {
    return PosPaymentMethodModel(
      name: json['name'] ?? '',
      value: json['value'] ?? '',
    );
  }
}

class PosSessionModel extends PosSessionEntity {
  const PosSessionModel({
    required super.id,
    required super.branchId,
    required super.posRegisterId,
    required super.openingFloat,
    super.status,
    required super.openedAt,
  });

  factory PosSessionModel.fromJson(Map<String, dynamic> json) {
    return PosSessionModel(
      id: json['id'],
      branchId: json['branch_id'],
      posRegisterId: json['pos_register_id'],
      openingFloat: json['opening_float']?.toString() ?? '0.00',
      status: json['status'],
      openedAt: json['opened_at'] ?? '',
    );
  }
}

class PosWaiterModel extends PosWaiterEntity {
  const PosWaiterModel({
    required super.id,
    required super.name,
    super.email,
    required super.status,
  });

  factory PosWaiterModel.fromJson(Map<String, dynamic> json) {
    return PosWaiterModel(
      id: json['id'],
      name: json['name'] ?? '',
      email: json['email'],
      status: json['status'] ?? 'active',
    );
  }
}

class PosMenuModel extends PosMenuEntity {
  const PosMenuModel({required super.id, required super.name, super.imageUrl});

  factory PosMenuModel.fromJson(Map<String, dynamic> json) {
    return PosMenuModel(
      id: json['id'],
      name: json['name'] ?? '',
      imageUrl: json['image_url'],
    );
  }
}
