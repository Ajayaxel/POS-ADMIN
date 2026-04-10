import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pos/themes/appcolors.dart';
import 'pages/home_page.dart';
import 'package:pos/features/sales/presentation/screens/sales_screen.dart';
import 'package:pos/features/inventory/presentation/screens/inventory_screen.dart';

import 'package:pos/features/branches/presentation/screens/branches_screen.dart';
import 'package:pos/features/discounts/presentation/screens/discounts_screen.dart';
import 'package:pos/features/menus/presentation/screens/menus_screen.dart';
import 'package:pos/features/pos/presentation/screens/pos_screen.dart';
import 'package:pos/features/seating_plan/presentation/screens/seating_plan_screen.dart';
import 'package:pos/features/seating_plan/presentation/screens/operational_seating_screen.dart';
import 'package:pos/features/sales/presentation/screens/orders_kds_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pos/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:pos/features/auth/presentation/bloc/auth_event.dart';
import 'package:pos/features/auth/presentation/bloc/auth_state.dart';
import 'package:pos/features/auth/presentation/screens/uniq_id.dart';
import 'package:pos/core/utils/widgets/logout_dialog.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  int _selectedIndex = 0;

  final List<Map<String, dynamic>> _navItems = [
    {'icon': Icons.dashboard_outlined, 'label': 'Dashboard'},
    {'icon': Icons.shopping_cart_outlined, 'label': 'Sales'},
    {'icon': Icons.inventory_2_outlined, 'label': 'Inventory'},
    {'icon': Icons.table_chart_outlined, 'label': 'Seating Plan'},
    {'icon': Icons.restaurant_menu_outlined, 'label': 'Menus'},
    {'icon': Icons.account_tree_outlined, 'label': 'Branches'},
    {'icon': Icons.point_of_sale_outlined, 'label': 'POS'},
    {'icon': Icons.discount_outlined, 'label': 'Discounts'},
    {'icon': Icons.settings_outlined, 'label': 'Settings'},
  ];

  @override
  Widget build(BuildContext context) {
    bool isMobile = MediaQuery.of(context).size.width < 1024;

    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is Unauthenticated) {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => const UniqIdScreen()),
            (route) => false,
          );
        }
      },
      child: Scaffold(
        key: _scaffoldKey,
        backgroundColor: Colors.white,
        body: Row(
          children: [
            if (!isMobile) _buildSidebar(),
            Expanded(
              child: Column(
                children: [
                  _buildHeader(isMobile),
                  Expanded(child: _buildBody()),
                ],
              ),
            ),
          ],
        ),
        drawer: isMobile ? Drawer(child: _buildSidebar()) : null,
      ),
    );
  }

  Widget _buildSidebar() {
    return Container(
      width: 230,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
            child: Text(
              'JUSTPOS',
              style: GoogleFonts.lato(
                fontSize: 24,
                fontWeight: FontWeight.w900,
                letterSpacing: 1,
              ),
            ),
          ),
          const SizedBox(height: 40),
          Expanded(
            child: ListView.builder(
              itemCount: _navItems.length,
              itemBuilder: (context, index) {
                bool isSelected = _selectedIndex == index;
                return _buildNavItem(
                  icon: _navItems[index]['icon'],
                  label: _navItems[index]['label'],
                  isSelected: isSelected,
                  onTap: () {
                    setState(() {
                      _selectedIndex = index;
                    });
                    if (MediaQuery.of(context).size.width < 1024) {
                      Navigator.pop(context);
                    }
                  },
                );
              },
            ),
          ),
          _buildNavItem(
            icon: Icons.logout,
            label: 'Logout',
            isSelected: false,
            onTap: () {
              LogoutDialog.show(
                context,
                onConfirm: () {
                  context.read<AuthBloc>().add(LogoutRequested());
                },
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: isSelected
                ? AppColors.redColor.withOpacity(0.1)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Icon(
                icon,
                color: isSelected ? AppColors.redColor : Colors.grey[600],
                size: 24,
              ),
              const SizedBox(width: 16),
              Text(
                label,
                style: GoogleFonts.lato(
                  color: isSelected ? AppColors.redColor : Colors.grey[600],
                  fontSize: 16,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(bool isMobile) {
    return Container(
      height: 90,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          if (isMobile)
            IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () => _scaffoldKey.currentState?.openDrawer(),
            ),
          Expanded(
            child: Container(
              height: 40,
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
          const SizedBox(width: 24),
          _buildHeaderIcon(
            Icons.calendar_today_outlined,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const OperationalSeatingScreen(),
                ),
              );
            },
          ),
          _buildHeaderIcon(
            Icons.restaurant_menu,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const OrdersKdsScreen(),
                ),
              );
            },
          ),
          _buildHeaderIcon(Icons.dark_mode_outlined),
          _buildHeaderIcon(Icons.notifications_none),
          const SizedBox(width: 16),
          const CircleAvatar(
            radius: 18,
            backgroundImage: NetworkImage(
              'https://i.pravatar.cc/150?u=a042581f4e29026704d',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderIcon(IconData icon, {VoidCallback? onTap}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Icon(icon, color: Colors.grey[600], size: 22),
        ),
      ),
    );
  }

  Widget _buildBody() {
    switch (_selectedIndex) {
      case 0:
        return const HomePage();
      case 1:
        return const SalesScreen();
      case 2:
        return const InventoryScreen();
      case 3:
        return const SeatingPlanScreen();
      case 4:
        return const MenusScreen();
      case 5:
        return const BranchesScreen();
      case 6:
        return const PosScreen();
      case 7:
        return const DiscountsScreen();
      default:
        return Center(
          child: Text(
            '${_navItems[_selectedIndex]['label']} Page coming soon...',
            style: GoogleFonts.lato(fontSize: 24, color: Colors.grey),
          ),
        );
    }
  }
}
