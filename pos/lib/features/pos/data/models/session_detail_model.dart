import '../../domain/entities/session_detail_entity.dart';

class SessionDetailModel extends SessionDetailEntity {
  SessionDetailModel({
    required super.id,
    required super.counter,
    required super.openedBy,
    required super.closedBy,
    required super.status,
    required super.openedAt,
    required super.closedAt,
    super.note,
    required super.cashSummary,
    required super.paymentBreakdown,
    required super.salesSummary,
  });

  factory SessionDetailModel.fromJson(Map<String, dynamic> json) {
    return SessionDetailModel(
      id: json['id'] ?? 0,
      counter: json['counter'] ?? '',
      openedBy: json['opened_by'] ?? '',
      closedBy: json['closed_by'] ?? '',
      status: json['status'] ?? '',
      openedAt: json['opened_at'] ?? '',
      closedAt: json['closed_at'] ?? '',
      note: json['notes'],
      cashSummary: CashSummaryModel.fromJson(json),
      paymentBreakdown: PaymentBreakdownModel.fromJson(json),
      salesSummary: SalesSummaryModel.fromJson(json),
    );
  }
}

class CashSummaryModel extends CashSummaryEntity {
  CashSummaryModel({
    required super.openingCash,
    required super.declaredCash,
    required super.cashOverShort,
  });

  factory CashSummaryModel.fromJson(Map<String, dynamic> json) {
    return CashSummaryModel(
      openingCash: json['opening_float']?.toString() ?? '0',
      declaredCash: json['declared_cash']?.toString() ?? '0',
      cashOverShort: json['cash_over_short']?.toString() ?? '0',
    );
  }
}

class PaymentBreakdownModel extends PaymentBreakdownEntity {
  PaymentBreakdownModel({
    required super.cardSales,
    required super.cashSales,
    required super.otherSales,
  });

  factory PaymentBreakdownModel.fromJson(Map<String, dynamic> json) {
    return PaymentBreakdownModel(
      cardSales: json['card_sales']?.toString() ?? '0',
      cashSales: json['cash_sales']?.toString() ?? '0',
      otherSales: json['other_sales']?.toString() ?? '0',
    );
  }
}

class SalesSummaryModel extends SalesSummaryEntity {
  SalesSummaryModel({
    required super.totalSales,
    required super.totalRefunds,
    required super.ordersCount,
  });

  factory SalesSummaryModel.fromJson(Map<String, dynamic> json) {
    return SalesSummaryModel(
      totalSales: json['total_sales']?.toString() ?? '0',
      totalRefunds: json['total_refunds']?.toString() ?? '0',
      ordersCount: json['orders_count']?.toString() ?? '0',
    );
  }
}
