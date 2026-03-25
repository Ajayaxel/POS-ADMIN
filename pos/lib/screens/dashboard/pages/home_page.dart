import 'package:flutter/material.dart';
import 'widgets/stat_cards.dart';
import 'widgets/dashboard_charts_section.dart';
import 'widgets/top_selling_products.dart';
import 'widgets/order_and_stock_widgets.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Stats Cards Row
          const StatCardsRow(),
          const SizedBox(height: 24),

          // Charts Section
          const DashboardChartsSection(),
          const SizedBox(height: 24),

          // Top Selling Products Table
          const TopSellingProducts(),
          const SizedBox(height: 24),

          // Recent Orders and Out of Stock
          LayoutBuilder(
            builder: (context, constraints) {
              bool isWide = constraints.maxWidth > 800;
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: isWide ? 2 : 1,
                    child: const RecentOrdersList(),
                  ),
                  const SizedBox(width: 24),
                  Expanded(flex: 1, child: const OutOfStockList()),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
