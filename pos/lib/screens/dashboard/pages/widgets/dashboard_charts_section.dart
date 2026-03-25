import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dashboard_charts.dart';

class DashboardChartsSection extends StatelessWidget {
  const DashboardChartsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isWide = constraints.maxWidth > 800;
        return Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: isWide ? 2 : 1,
                  child: _buildChartContainer(
                    'Daily Sales Trend',
                    '',
                    const SizedBox(height: 250, child: SalesTrendChart()),
                    extraHeader: _buildSalesTrendLegend(),
                  ),
                ),
                if (isWide) const SizedBox(width: 24),
                if (isWide)
                  Expanded(
                    flex: 1,
                    child: _buildChartContainer(
                      'Total Sales',
                      '',
                      const SizedBox(height: 250, child: TotalSalesChart()),
                    ),
                  ),
              ],
            ),
            if (!isWide) const SizedBox(height: 24),
            if (!isWide)
              _buildChartContainer(
                'Total Sales',
                '',
                const SizedBox(height: 350, child: TotalSalesChart()),
              ),
          ],
        );
      },
    );
  }

  Widget _buildChartContainer(
    String title,
    String subtitle,
    Widget content, {
    Widget? extraHeader,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFF6F6F6),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text(
                    title,
                    style: GoogleFonts.lato(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (extraHeader != null) ...[
                    const SizedBox(width: 8),
                    Container(height: 16, width: 1, color: Colors.grey[300]),
                    const SizedBox(width: 16),
                    extraHeader,
                  ],
                ],
              ),
              if (subtitle.isNotEmpty)
                Text(
                  subtitle,
                  style: GoogleFonts.lato(
                    fontSize: 12,
                    color: Colors.grey[400],
                  ),
                ),
            ],
          ),
          const SizedBox(height: 20),
          content,
        ],
      ),
    );
  }

  Widget _buildSalesTrendLegend() {
    return Row(
      children: [
        _buildLegendDot(Colors.black, 'Current Week', '\$58,211'),
        const SizedBox(width: 24),
        _buildLegendDot(Colors.blue[200]!, 'Previous Week', '\$68,768'),
      ],
    );
  }

  Widget _buildLegendDot(Color color, String label, String value) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: GoogleFonts.lato(fontSize: 12, color: Colors.grey[500]),
        ),
        const SizedBox(width: 4),
        Text(
          value,
          style: GoogleFonts.lato(
            fontSize: 12,
            color: Colors.grey[600],
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
