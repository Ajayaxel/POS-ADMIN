class SessionEntity {
  final int id;
  final String counter;
  final String branch;
  final String openedBy;
  final String closedBy;
  final String status;
  final String openedAt;
  final String closedAt;
  final String openingFloat;
  final String declaredCash;
  final String? notes;

  SessionEntity({
    required this.id,
    required this.counter,
    required this.branch,
    required this.openedBy,
    required this.closedBy,
    required this.status,
    required this.openedAt,
    required this.closedAt,
    required this.openingFloat,
    required this.declaredCash,
    this.notes,
  });
}
