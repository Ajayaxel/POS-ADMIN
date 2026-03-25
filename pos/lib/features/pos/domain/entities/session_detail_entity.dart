class SessionDetailEntity {
  final int id;
  final String counter;
  final String openedBy;
  final String closedBy;
  final String status;
  final String openedAt;
  final String closedAt;
  final String? note;
  
  final CashSummaryEntity cashSummary;
  final PaymentBreakdownEntity paymentBreakdown;
  final SalesSummaryEntity salesSummary;

  SessionDetailEntity({
    required this.id,
    required this.counter,
    required this.openedBy,
    required this.closedBy,
    required this.status,
    required this.openedAt,
    required this.closedAt,
    this.note,
    required this.cashSummary,
    required this.paymentBreakdown,
    required this.salesSummary,
  });
}

class CashSummaryEntity {
  final String openingCash;
  final String declaredCash;
  final String cashOverShort;

  CashSummaryEntity({
    required this.openingCash,
    required this.declaredCash,
    required this.cashOverShort,
  });
}

class PaymentBreakdownEntity {
  final String cardSales;
  final String cashSales;
  final String otherSales;

  PaymentBreakdownEntity({
    required this.cardSales,
    required this.cashSales,
    required this.otherSales,
  });
}

class SalesSummaryEntity {
  final String totalSales;
  final String totalRefunds;
  final String ordersCount;

  SalesSummaryEntity({
    required this.totalSales,
    required this.totalRefunds,
    required this.ordersCount,
  });
}
