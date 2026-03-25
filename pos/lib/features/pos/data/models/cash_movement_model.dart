import '../../domain/entities/cash_movement_entity.dart';

class CashMovementModel extends CashMovementEntity {
  CashMovementModel({
    required super.counter,
    required super.branch,
    required super.direction,
    required super.reason,
    required super.balanceBefore,
    required super.amount,
    required super.balanceAfter,
    required super.occurredAt,
  });

  factory CashMovementModel.fromJson(Map<String, dynamic> json) {
    return CashMovementModel(
      counter: json['counter'] ?? '',
      branch: json['branch'] ?? '',
      direction: json['direction'] ?? '',
      reason: json['reason'] ?? '',
      balanceBefore: json['balance_before']?.toString() ?? '0',
      amount: json['amount']?.toString() ?? '0',
      balanceAfter: json['balance_after']?.toString() ?? '0',
      occurredAt: json['occurred_at'] ?? '',
    );
  }
}
