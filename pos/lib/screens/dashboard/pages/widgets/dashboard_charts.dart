import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SalesTrendChart extends StatelessWidget {
  const SalesTrendChart({super.key});

  @override
  Widget build(BuildContext context) {
    return LineChart(
      LineChartData(
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          horizontalInterval: 25,
          getDrawingHorizontalLine: (value) {
            return FlLine(color: Colors.grey[200], strokeWidth: 1);
          },
        ),
        titlesData: FlTitlesData(
          show: true,
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 30,
              interval: 1,
              getTitlesWidget: (value, meta) {
                const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
                if (value >= 0 && value < days.length) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text(
                      days[value.toInt()],
                      style: GoogleFonts.lato(
                        color: Colors.grey[400],
                        fontSize: 12,
                      ),
                    ),
                  );
                }
                return const Text('');
              },
            ),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              interval: 25,
              getTitlesWidget: (value, meta) {
                if (value == 0)
                  return Text(
                    '0',
                    style: GoogleFonts.lato(
                      color: Colors.grey[400],
                      fontSize: 12,
                    ),
                  );
                return Text(
                  '${value.toInt()}k',
                  style: GoogleFonts.lato(
                    color: Colors.grey[400],
                    fontSize: 12,
                  ),
                );
              },
              reservedSize: 42,
            ),
          ),
        ),
        borderData: FlBorderData(show: false),
        minX: 0,
        maxX: 6,
        minY: 0,
        maxY: 100,
        lineBarsData: [
          // Previous Week (Dashed Blue)
          LineChartBarData(
            spots: const [
              FlSpot(0, 15),
              FlSpot(1, 35),
              FlSpot(2, 40),
              FlSpot(3, 30),
              FlSpot(4, 20),
              FlSpot(5, 80),
              FlSpot(6, 100),
            ],
            isCurved: true,
            color: Colors.blue[100],
            barWidth: 2,
            isStrokeCapRound: true,
            dotData: const FlDotData(show: false),
            belowBarData: BarAreaData(show: false),
            dashArray: [5, 5],
          ),
          // Current Week (Solid Red/Orange)
          LineChartBarData(
            spots: const [
              FlSpot(0, 20),
              FlSpot(1, 30),
              FlSpot(2, 50),
              FlSpot(3, 40),
              FlSpot(4, 60),
              FlSpot(5, 40),
              FlSpot(6, 80),
            ],
            isCurved: true,
            color: const Color(0xFFE12601),
            barWidth: 3,
            isStrokeCapRound: true,
            dotData: const FlDotData(show: false),
            belowBarData: BarAreaData(show: false),
          ),
        ],
      ),
    );
  }
}

class TotalSalesChart extends StatelessWidget {
  const TotalSalesChart({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: PieChart(
            PieChartData(
              sectionsSpace: 4,
              centerSpaceRadius: 40,
              sections: [
                PieChartSectionData(
                  color: const Color(0xFF81C784),
                  value: 40,
                  title: '',
                  radius: 40,
                ),
                PieChartSectionData(
                  color: const Color(0xFFDCE775),
                  value: 30,
                  title: '',
                  radius: 40,
                ),
                PieChartSectionData(
                  color: const Color(0xFFFFF176),
                  value: 15,
                  title: '',
                  radius: 40,
                ),
                PieChartSectionData(
                  color: const Color(0xFFE6EE9C),
                  value: 15,
                  title: '',
                  radius: 40,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        _buildLegendItem('Cash', '\$300.56', const Color(0xFFFFF176)),
        const SizedBox(height: 12),
        _buildLegendItem('Card', '\$135.18', const Color(0xFFDCE775)),
        const SizedBox(height: 12),
        _buildLegendItem('UPI', '\$78.02', const Color(0xFF81C784)),
      ],
    );
  }

  Widget _buildLegendItem(String label, String value, Color color) {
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
          style: GoogleFonts.lato(
            fontSize: 14,
            color: Colors.grey[600],
            fontWeight: FontWeight.w500,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: GoogleFonts.lato(
            fontSize: 14,
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
