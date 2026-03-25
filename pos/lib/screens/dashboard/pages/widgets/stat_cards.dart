import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class StatCardsRow extends StatelessWidget {
  const StatCardsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        _buildStatsCard(
          'Today\'s Sales',
          '₹45,280',
          '+12% from yesterday',
          Icons.payments_outlined,
          const Color(0xFFE8F5E9),
          Colors.green,
        ),
        _buildStatsCard(
          'Active Orders',
          '12',
          '8 pending',
          Icons.shopping_cart_outlined,
          const Color(0xFFFFF3E0),
          Colors.orange,
        ),
        _buildStatsCard(
          'Inventory Alerts',
          '7',
          'Low stock',
          Icons.warning_amber_outlined,
          const Color(0xFFFFEBEE),
          Colors.red,
        ),
        _buildStatsCard(
          'Avg Order Value',
          '₹150.00',
          'Spend per order',
          Icons.receipt_long_outlined,
          const Color(0xFFE3F2FD),
          Colors.blue,
        ),
        _buildStatsCard(
          'Total Users',
          '75/80',
          'Active staffs',
          Icons.people_outline,
          const Color(0xFFF3E5F5),
          Colors.purple,
        ),
      ],
    );
  }

  Widget _buildStatsCard(
    String title,
    String value,
    String subtitle,
    IconData icon,
    Color bgColor,
    Color iconColor,
  ) {
    return Container(
      width: 180,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: GoogleFonts.lato(
                  fontSize: 13,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: iconColor, size: 18),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: GoogleFonts.lato(
              fontSize: 20,
              fontWeight: FontWeight.w900,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: GoogleFonts.lato(
              fontSize: 12,
              color: iconColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
