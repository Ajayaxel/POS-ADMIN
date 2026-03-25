import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TopSellingProducts extends StatelessWidget {
  const TopSellingProducts({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Top Selling Products',
            style: GoogleFonts.lato(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          Table(
            children: [
              _buildTableRow([
                'Name',
                'Price',
                'Quantity',
                'Amount',
              ], isHeader: true),
              _buildTableRow([
                'Grilled Chicken',
                '\$79.49',
                '82',
                '\$6,518.18',
              ]),
              _buildTableRow(['Pasta', '\$128.50', '37', '\$4,754.50']),
              _buildTableRow(['Steak', '\$39.99', '64', '\$2,559.36']),
              _buildTableRow(['Cesar Salad', '\$20.00', '184', '\$3,680.00']),
            ],
          ),
        ],
      ),
    );
  }

  TableRow _buildTableRow(List<String> cells, {bool isHeader = false}) {
    return TableRow(
      children: cells.map((cell) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Text(
            cell,
            style: GoogleFonts.lato(
              fontSize: 14,
              color: isHeader ? Colors.grey[500] : Colors.black,
              fontWeight: isHeader ? FontWeight.normal : FontWeight.w500,
            ),
          ),
        );
      }).toList(),
    );
  }
}
