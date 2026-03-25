class InventorySetupRequest {
  final int branchId;
  final bool lowStockAlerts;

  InventorySetupRequest({required this.branchId, required this.lowStockAlerts});

  Map<String, dynamic> toJson() {
    return {'branch_id': branchId, 'low_stock_alerts': lowStockAlerts};
  }
}
