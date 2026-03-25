import '../../domain/entities/session_entity.dart';

class SessionModel extends SessionEntity {
  SessionModel({
    required super.id,
    required super.counter,
    required super.branch,
    required super.openedBy,
    required super.closedBy,
    required super.status,
    required super.openedAt,
    required super.closedAt,
    required super.openingFloat,
    required super.declaredCash,
    super.notes,
  });

  factory SessionModel.fromJson(Map<String, dynamic> json) {
    return SessionModel(
      id: json['id'] ?? 0,
      counter: json['counter'] ?? '',
      branch: json['branch'] ?? '',
      openedBy: json['opened_by'] ?? '',
      closedBy: json['closed_by'] ?? '',
      status: json['status'] ?? '',
      openedAt: json['opened_at'] ?? '',
      closedAt: json['closed_at'] ?? '',
      openingFloat: json['opening_float']?.toString() ?? '0.00',
      declaredCash: json['declared_cash']?.toString() ?? '',
      notes: json['notes'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'counter': counter,
      'branch': branch,
      'opened_by': openedBy,
      'closed_by': closedBy,
      'status': status,
      'opened_at': openedAt,
      'closed_at': closedAt,
      'opening_float': openingFloat,
      'declared_cash': declaredCash,
      'notes': notes,
    };
  }
}
