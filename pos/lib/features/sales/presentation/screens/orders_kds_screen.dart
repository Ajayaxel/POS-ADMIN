import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pos/themes/appcolors.dart';

class OrdersKdsScreen extends StatefulWidget {
  const OrdersKdsScreen({super.key});

  @override
  State<OrdersKdsScreen> createState() => _OrdersKdsScreenState();
}

class _OrdersKdsScreenState extends State<OrdersKdsScreen> {
  String _selectedTab = 'All Order';
  String _orderType = 'Dine in';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          _buildHeader(),
          _buildSubHeader(),
          Expanded(child: _buildOrdersMasonryGrid()),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      height: 90,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.grid_view_rounded, size: 28),
            onPressed: () => Navigator.pop(context),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Container(
              height: 44,
              decoration: BoxDecoration(
                color: const Color(0xFFF5F6FA),
                borderRadius: BorderRadius.circular(8),
              ),
              child: TextField(
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.search, color: Colors.grey[400]),
                  hintText: 'Search',
                  hintStyle: GoogleFonts.lato(color: Colors.grey[400]),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 10),
                ),
              ),
            ),
          ),
          const SizedBox(width: 40),
          Row(
            children: [
              _buildHeaderIcon(Icons.calendar_today_outlined),
              const SizedBox(width: 12),
              _buildHeaderIcon(Icons.restaurant_menu, isSelected: true),
              const SizedBox(width: 12),
              _buildHeaderIcon(Icons.dark_mode_outlined),
              const SizedBox(width: 12),
              _buildHeaderIcon(Icons.notifications_none_outlined),
              const SizedBox(width: 16),
              const CircleAvatar(
                radius: 18,
                backgroundImage: NetworkImage(
                  'https://i.pravatar.cc/150?u=a042581f4e29026704d',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderIcon(IconData icon, {bool isSelected = false}) {
    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        color: isSelected ? AppColors.redColor : const Color(0xFFF3F3F3),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(
        icon,
        color: isSelected ? Colors.white : Colors.black54,
        size: 22,
      ),
    );
  }

  Widget _buildSubHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: const Color(0xFFF3F3F3),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                _buildStatusTab('All Order'),
                _buildStatusTab('Cooking'),
                _buildStatusTab('Completed'),
                _buildStatusTab('Pending'),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: const Color(0xFFF3F3F3),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                _buildTypeTab('Dine in'),
                const SizedBox(width: 4),
                _buildTypeTab('Delivery'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusTab(String label) {
    bool isSelected = _selectedTab == label;
    return GestureDetector(
      onTap: () => setState(() => _selectedTab = label),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: isSelected
              ? Border.all(color: AppColors.redColor, width: 1.5)
              : null,
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 6,
                    offset: const Offset(0, 3),
                  ),
                ]
              : null,
        ),
        child: Text(
          label,
          style: GoogleFonts.lato(
            color: isSelected ? AppColors.redColor : const Color(0xFF595959),
            fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  Widget _buildTypeTab(String label) {
    bool isSelected = _orderType == label;
    return GestureDetector(
      onTap: () => setState(() => _orderType = label),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: isSelected
              ? Border.all(color: AppColors.redColor, width: 1.5)
              : null,
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 6,
                    offset: const Offset(0, 3),
                  ),
                ]
              : null,
        ),
        child: Text(
          label,
          style: GoogleFonts.lato(
            color: isSelected ? AppColors.redColor : const Color(0xFF595959),
            fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  Widget _buildOrdersMasonryGrid() {
    List<_OrderData> filteredOrders = _getFilteredOrders();

    if (filteredOrders.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.receipt_long_outlined,
              size: 64,
              color: Colors.grey[300],
            ),
            const SizedBox(height: 16),
            Text(
              'No $_selectedTab Orders Found',
              style: GoogleFonts.lato(
                fontSize: 18,
                color: Colors.grey,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: SingleChildScrollView(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: _buildOrderColumn(filteredOrders, 0, 4)),
            const SizedBox(width: 24),
            Expanded(child: _buildOrderColumn(filteredOrders, 1, 4)),
            const SizedBox(width: 24),
            Expanded(child: _buildOrderColumn(filteredOrders, 2, 4)),
            const SizedBox(width: 24),
            Expanded(child: _buildOrderColumn(filteredOrders, 3, 4)),
          ],
        ),
      ),
    );
  }

  List<_OrderData> _getFilteredOrders() {
    List<_OrderData> allOrders = _getDummyOrders();

    // Filter by Order Type (Dine in / Delivery)
    List<_OrderData> typeFiltered = allOrders.where((o) {
      if (_orderType == 'Dine in') {
        return o.type.contains('Table') || o.type.contains('Take-Out');
      } else {
        return o.type == 'Delivery';
      }
    }).toList();

    // Filter by Status Tab
    if (_selectedTab == 'All Order') {
      return typeFiltered;
    } else {
      return typeFiltered.where((o) => o.status == _selectedTab).toList();
    }
  }

  Widget _buildOrderColumn(List<_OrderData> orders, int offset, int colCount) {
    List<_OrderData> colOrders = [];
    for (int i = 0; i < orders.length; i++) {
      if (i % colCount == offset) {
        colOrders.add(orders[i]);
      }
    }

    return Column(
      children: colOrders.map((order) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 24),
          child: _buildOrderCard(order),
        );
      }).toList(),
    );
  }

  Widget _buildOrderCard(_OrderData order) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF9FAFB),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5E7EB)),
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
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: const BoxDecoration(
              color: AppColors.redColor,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Order #${order.orderId}',
                      style: GoogleFonts.lato(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        fontSize: 16,
                      ),
                    ),
                    Text(
                      order.time,
                      style: GoogleFonts.lato(
                        color: Colors.white.withOpacity(0.85),
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                Icon(order.icon, color: Colors.white, size: 26),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  order.type,
                  style: GoogleFonts.lato(
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                    color: Colors.black87,
                  ),
                ),
                Text(
                  order.status,
                  style: GoogleFonts.lato(
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                    color: order.isCompleted
                        ? const Color(0xFF52C41A)
                        : (order.status == 'Cooking'
                              ? Colors.black54
                              : Colors.orange),
                  ),
                ),
              ],
            ),
          ),
          const Divider(
            height: 1,
            color: Color(0xFFEEEEEE),
            indent: 16,
            endIndent: 16,
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: order.items
                  .map((item) => _buildOrderItem(item))
                  .toList(),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Container(
              width: double.infinity,
              height: 48,
              decoration: BoxDecoration(
                color: order.isCompleted
                    ? const Color(0xFFD9F7BE)
                    : Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: order.isCompleted
                      ? const Color(0xFF52C41A)
                      : AppColors.redColor,
                  width: 1.2,
                ),
              ),
              alignment: Alignment.center,
              child: Text(
                order.action,
                style: GoogleFonts.lato(
                  color: order.isCompleted
                      ? const Color(0xFF389E0D)
                      : AppColors.redColor,
                  fontWeight: FontWeight.w800,
                  fontSize: 15,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderItem(_OrderItem item) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'x${item.qty}',
                style: GoogleFonts.lato(
                  fontWeight: FontWeight.w800,
                  fontSize: 15,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  item.name,
                  style: GoogleFonts.lato(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                    color: const Color(0xFF262626),
                  ),
                ),
              ),
            ],
          ),
          if (item.note != null)
            Padding(
              padding: const EdgeInsets.only(left: 36, top: 4),
              child: Text(
                'Note: ${item.note}',
                style: GoogleFonts.lato(
                  color: Colors.grey[500],
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
        ],
      ),
    );
  }

  List<_OrderData> _getDummyOrders() {
    return [
      _OrderData(
        orderId: '45427',
        time: '01:25 pm',
        type: 'Table - 0005',
        status: 'Cooking',
        items: [
          _OrderItem(qty: 2, name: 'Grilled Chicken'),
          _OrderItem(qty: 1, name: 'Caesar Salad', note: 'No croutons'),
          _OrderItem(qty: 3, name: 'Pasta Alfredo'),
          _OrderItem(qty: 1, name: 'Fish & Chips'),
          _OrderItem(qty: 2, name: 'Iced Tea'),
          _OrderItem(qty: 1, name: 'Steak', note: 'Medium rare'),
        ],
        action: 'Mark Done',
        icon: Icons.soup_kitchen,
      ),
      _OrderData(
        orderId: '45428',
        time: '01:30 pm',
        type: 'Delivery',
        status: 'Pending',
        items: [
          _OrderItem(qty: 2, name: 'Grilled Chicken'),
          _OrderItem(qty: 1, name: 'Caesar Salad'),
        ],
        action: 'Start Cooking',
        icon: Icons.local_shipping,
      ),
      _OrderData(
        orderId: '45429',
        time: '01:35 pm',
        type: 'Table - 0004',
        status: 'Completed',
        items: [
          _OrderItem(qty: 2, name: 'Grilled Chicken'),
          _OrderItem(qty: 1, name: 'Caesar Salad'),
          _OrderItem(qty: 3, name: 'Pasta Alfredo'),
        ],
        action: 'Completed',
        isCompleted: true,
        icon: Icons.soup_kitchen,
      ),
      _OrderData(
        orderId: '45430',
        time: '01:40 pm',
        type: 'Take-Out',
        status: 'Completed',
        items: [
          _OrderItem(qty: 2, name: 'Fish & Chips'),
          _OrderItem(qty: 2, name: 'Iced Tea'),
        ],
        action: 'Completed',
        isCompleted: true,
        icon: Icons.print,
      ),
      _OrderData(
        orderId: '45431',
        time: '01:45 pm',
        type: 'Table - 0001',
        status: 'Cooking',
        items: [
          _OrderItem(qty: 4, name: 'Watermelon Juice'),
          _OrderItem(qty: 1, name: 'Vegetable Biryani'),
        ],
        action: 'Mark Done',
        icon: Icons.soup_kitchen,
      ),
      _OrderData(
        orderId: '45432',
        time: '01:50 pm',
        type: 'Delivery',
        status: 'Cooking',
        items: [
          _OrderItem(qty: 2, name: 'Iced Tea'),
          _OrderItem(qty: 1, name: 'Raita'),
        ],
        action: 'Mark Done',
        icon: Icons.local_shipping,
      ),
      _OrderData(
        orderId: '45433',
        time: '01:55 pm',
        type: 'Table - 0009',
        status: 'Pending',
        items: [_OrderItem(qty: 1, name: 'Steak', note: 'Rare')],
        action: 'Start Cooking',
        icon: Icons.soup_kitchen,
      ),
      _OrderData(
        orderId: '45434',
        time: '02:00 pm',
        type: 'Delivery',
        status: 'Completed',
        items: [_OrderItem(qty: 3, name: 'Coke')],
        action: 'Completed',
        isCompleted: true,
        icon: Icons.local_shipping,
      ),
    ];
  }
}

class _OrderData {
  final String orderId;
  final String time;
  final String type;
  final String status;
  final List<_OrderItem> items;
  final String action;
  final IconData icon;
  final bool isCompleted;

  _OrderData({
    required this.orderId,
    required this.time,
    required this.type,
    required this.status,
    required this.items,
    required this.action,
    required this.icon,
    this.isCompleted = false,
  });
}

class _OrderItem {
  final int qty;
  final String name;
  final String? note;

  _OrderItem({required this.qty, required this.name, this.note});
}
