class CashMovementEntity {
  final String counter;
  final String branch;
  final String direction;
  final String reason;
  final String balanceBefore;
  final String amount;
  final String balanceAfter;
  final String occurredAt;

  CashMovementEntity({
    required this.counter,
    required this.branch,
    required this.direction,
    required this.reason,
    required this.balanceBefore,
    required this.amount,
    required this.balanceAfter,
    required this.occurredAt,
  });
}
