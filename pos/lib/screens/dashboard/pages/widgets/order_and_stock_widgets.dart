import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class RecentOrdersList extends StatelessWidget {
  const RecentOrdersList({super.key});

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
            'Recent Orders',
            style: GoogleFonts.lato(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          _buildOrderItem(
            'T5',
            'John Mathew',
            '3 Items, Dine-In',
            'Ready',
            Colors.green,
          ),
          _buildOrderItem(
            'T2',
            'John Mathew',
            '3 Items, Dine-In',
            'In Progress',
            Colors.orange,
          ),
          _buildOrderItem(
            'T3',
            'John Mathew',
            '3 Items, Dine-In',
            'Ready',
            Colors.green,
          ),
          _buildOrderItem(
            'T8',
            'John Mathew',
            '3 Items, Dine-In',
            'Ready',
            Colors.green,
          ),
        ],
      ),
    );
  }

  Widget _buildOrderItem(
    String table,
    String name,
    String details,
    String status,
    Color statusColor,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFFE12601), // Red accent color
              borderRadius: BorderRadius.circular(4),
            ),
            child: Center(
              child: Text(
                table,
                style: GoogleFonts.lato(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: GoogleFonts.lato(fontWeight: FontWeight.bold),
                ),
                Text(
                  details,
                  style: GoogleFonts.lato(
                    fontSize: 12,
                    color: Colors.grey[500],
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              status,
              style: GoogleFonts.lato(
                fontSize: 10,
                color: statusColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class OutOfStockList extends StatelessWidget {
  const OutOfStockList({super.key});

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
            'Out of Stock',
            style: GoogleFonts.lato(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          _buildStockItem('Espresso', 'Available on 04:00pm'),
          _buildStockItem('Latte', 'Available on 04:00pm'),
          _buildStockItem('Espresso', 'Available on 04:00pm'),
          _buildStockItem('Latte', 'Available on 04:00pm'),
        ],
      ),
    );
  }

  Widget _buildStockItem(String name, String time) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(name, style: GoogleFonts.lato(fontWeight: FontWeight.bold)),
          Row(
            children: [
              Text(
                'Available on ',
                style: GoogleFonts.lato(fontSize: 12, color: Colors.grey[500]),
              ),
              Text(
                time.split(' ').last,
                style: GoogleFonts.lato(
                  fontSize: 12,
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const Divider(),
        ],
      ),
    );
  }
}
