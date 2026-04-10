import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pos/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:pos/features/auth/presentation/bloc/auth_state.dart';
import 'package:pos/features/seating_plan/domain/entities/seating_plan_entity.dart';
import 'package:pos/features/seating_plan/domain/entities/pos_general_data_entity.dart';
import 'package:pos/features/seating_plan/domain/entities/pos_category_item_entity.dart';
import 'package:pos/features/seating_plan/domain/entities/pos_order_list_entity.dart';
import 'package:pos/features/seating_plan/presentation/bloc/seating_plan_bloc.dart';
import 'package:pos/features/seating_plan/presentation/bloc/seating_plan_event.dart';
import 'package:pos/features/seating_plan/presentation/bloc/seating_plan_state.dart';
import 'package:pos/themes/appcolors.dart';
import 'package:pos/core/utils/widgets/app_loader.dart';
import 'package:pos/core/utils/widgets/pos_header.dart';
import 'package:pos/features/pos_order/presentation/screens/pos_order_screen.dart';

class OperationalSeatingScreen extends StatefulWidget {
  const OperationalSeatingScreen({super.key});

  @override
  State<OperationalSeatingScreen> createState() =>
      _OperationalSeatingScreenState();
}

class _OperationalSeatingScreenState extends State<OperationalSeatingScreen> {
  String _searchQuery = '';
  String _selectedStatus = 'All';
  SeatingPlanBranchFormDataEntity? _selectedBranch;
  SeatingPlanFloorFormDataEntity? _selectedFloor;
  SeatingPlanZoneFormDataEntity? _selectedZone;

  // New state for the redesigned header
  String _selectedView = 'Orders'; // Keypad, Items, Orders
  String _selectedOrderType = 'Table'; // Table, Takeaway, Delivery
  String? _selectedMenu;
  String? _selectedRegister;
  List<PosMenuEntity> _menus = [];
  List<PosSessionEntity> _sessions = [];

  @override
  void initState() {
    super.initState();
    _fetchInitialData();
  }

  String? _getUniqueId() {
    final authState = context.read<AuthBloc>().state;
    if (authState is LoginSuccess) return authState.uniqueId;
    if (authState is Authenticated) return authState.uniqueId;
    if (authState is FindOrganizationSuccess) {
      return authState.organization.uniqueId;
    }
    return null;
  }

  void _fetchInitialData() {
    final uniqueId = _getUniqueId();
    if (uniqueId != null) {
      context.read<SeatingPlanBloc>().add(
        GetSeatingPlanTablesRequested(uniqueId: uniqueId),
      );
    }
  }

  void _fetchGeneralData(int branchId) {
    final uniqueId = _getUniqueId();
    if (uniqueId != null) {
      context.read<SeatingPlanBloc>().add(
        GetPosGeneralDataRequested(uniqueId: uniqueId, branchId: branchId),
      );
      _fetchOrdersByBranch(branchId);
    }
  }

  void _fetchTablesByBranch(int branchId) {
    final uniqueId = _getUniqueId();
    if (uniqueId != null) {
      context.read<SeatingPlanBloc>().add(
        GetSeatingPlanTablesByBranchRequested(
          uniqueId: uniqueId,
          branchId: branchId,
        ),
      );
    }
  }

  void _fetchCategoriesWithItems(int menuId) {
    final uniqueId = _getUniqueId();
    if (uniqueId != null) {
      context.read<SeatingPlanBloc>().add(
        GetPosCategoriesWithItemsRequested(uniqueId: uniqueId, menuId: menuId),
      );
    }
  }

  void _fetchOrdersByBranch(int branchId) {
    final uniqueId = _getUniqueId();
    if (uniqueId != null) {
      context.read<SeatingPlanBloc>().add(
        GetPosOrdersByBranchRequested(uniqueId: uniqueId, branchId: branchId),
      );
    }
  }

  List<SeatingPlanTableEntity> _getFilteredTables(
    List<SeatingPlanTableEntity> tables,
  ) {
    return tables.where((table) {
      final matchesSearch = table.name.toLowerCase().contains(
        _searchQuery.toLowerCase(),
      );
      final matchesStatus =
          _selectedStatus == 'All' ||
          table.status.toLowerCase() == _selectedStatus.toLowerCase();
      final matchesFloor =
          _selectedFloor == null || table.floorId == _selectedFloor!.id;
      final matchesZone =
          _selectedZone == null || table.zoneId == _selectedZone!.id;

      return matchesSearch && matchesStatus && matchesFloor && matchesZone;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    bool isPushed = Navigator.of(context).canPop();

    return Scaffold(
      backgroundColor: Colors.white,
      body: BlocListener<SeatingPlanBloc, SeatingPlanState>(
        listener: (context, state) {
          if (state.status == SeatingPlanStatus.loaded &&
              state.generalData != null) {
            setState(() {
              _menus = state.generalData!.menus;
              _sessions = state.generalData!.posSessions;

              if (_menus.isNotEmpty && _selectedMenu == null) {
                _selectedMenu = _menus.first.name;
                _fetchCategoriesWithItems(_menus.first.id);
              }
              if (_sessions.isNotEmpty && _selectedRegister == null) {
                _selectedRegister = 'Register ${_sessions.first.posRegisterId}';
              }

              // Initialize _selectedOrderType if it's still default or not in the list
              if (state.generalData!.orderTypes.isNotEmpty) {
                bool currentTypeExists = state.generalData!.orderTypes.any(
                  (t) =>
                      t.name.toLowerCase() ==
                          _selectedOrderType.toLowerCase() ||
                      t.value.toLowerCase() == _selectedOrderType.toLowerCase(),
                );

                if (!currentTypeExists || _selectedOrderType == 'Table') {
                  // Try to find "Dine-In" or "Table" in the list, otherwise use the first one
                  // Using cast and explicit generic type to avoid runtime type issues with models vs entities
                  final defaultType = state.generalData!.orderTypes
                      .cast<PosOrderTypeEntity>()
                      .firstWhere(
                        (t) =>
                            t.value.contains('dine_in') ||
                            t.value.contains('table'),
                        orElse: () => state.generalData!.orderTypes.first,
                      );
                  _selectedOrderType = defaultType.name;
                }
              }
            });
          }
          if (state.status == SeatingPlanStatus.error &&
              state.message != null) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message!)));
          }
        },
        child: BlocBuilder<SeatingPlanBloc, SeatingPlanState>(
          builder: (context, state) {
            if (state.status == SeatingPlanStatus.loading) {
              return const Center(child: AppLoader());
            }

            if (state.status == SeatingPlanStatus.loaded ||
                state.tables.isNotEmpty) {
              // Set initial branch if not set
              if (_selectedBranch == null &&
                  state.formData != null &&
                  state.formData!.branches.isNotEmpty) {
                _selectedBranch = state.formData!.branches.first;
                _fetchGeneralData(_selectedBranch!.id);
              }

              final filteredTables = _getFilteredTables(state.tables);

              return Column(
                children: [
                  PosHeader(
                    isPushed: isPushed,
                    onSearchChanged: (value) {
                      setState(() {
                        _searchQuery = value;
                      });
                    },
                  ),
                  _buildFilterBar(state),
                  Expanded(child: _buildGrid(state, filteredTables)),
                ],
              );
            }

            if (state.status == SeatingPlanStatus.error &&
                state.tables.isEmpty) {
              return Center(child: Text(state.message ?? 'An error occurred'));
            }

            return const Center(child: AppLoader());
          },
        ),
      ),
    );
  }

  Widget _buildFilterBar(SeatingPlanState state) {
    final formData = state.formData;
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Row 1: Sidebar icon and Dropdowns
          Row(
            children: [
              _buildSidebarIcon(),
              const SizedBox(width: 12),
              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _buildNewDropdown(
                        _selectedBranch?.name ?? 'Branch',
                        onTap: () {
                          if (formData == null) return;
                          _showPicker(
                            title: 'Select Branch',
                            items: formData.branches
                                .map((b) => b.name)
                                .toList(),
                            onSelect: (index) {
                              setState(() {
                                _selectedBranch = formData.branches[index];
                                _selectedFloor = null;
                                _selectedZone = null;
                                _selectedMenu = null;
                                _selectedRegister = null;
                              });
                              _fetchTablesByBranch(_selectedBranch!.id);
                              _fetchGeneralData(_selectedBranch!.id);
                            },
                          );
                        },
                      ),
                      const SizedBox(width: 12),
                      _buildNewDropdown(
                        _selectedMenu ?? 'Select Menu',
                        onTap: () {
                          if (_menus.isEmpty) return;
                          _showPicker(
                            title: 'Select Menu',
                            items: _menus.map((m) => m.name).toList(),
                            onSelect: (index) {
                              setState(() {
                                _selectedMenu = _menus[index].name;
                              });
                              _fetchCategoriesWithItems(_menus[index].id);
                            },
                          );
                        },
                      ),
                      const SizedBox(width: 12),
                      _buildNewDropdown(
                        _selectedRegister ?? 'Select Register',
                        onTap: () {
                          if (_sessions.isEmpty) return;
                          _showPicker(
                            title: 'Select Register',
                            items: _sessions
                                .map((s) => 'Register ${s.posRegisterId}')
                                .toList(),
                            onSelect: (index) {
                              setState(() {
                                _selectedRegister =
                                    'Register ${_sessions[index].posRegisterId}';
                              });
                            },
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Row 2: Items, Orders chips
          Row(
            children: [
              _buildViewChip('Items', isSelected: _selectedView == 'Items'),
              const SizedBox(width: 12),
              _buildViewChip('Orders', isSelected: _selectedView == 'Orders'),
            ],
          ),
          const SizedBox(height: 16),
          // Row 3: Dynamic Order Type tabs
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                // 1. Manual Table Tab (Always first)
                _buildOrderTypeTab(
                  'Table',
                  isSelected:
                      _selectedOrderType.toLowerCase() == 'table' ||
                      _selectedOrderType.toLowerCase() == 'dine_in' ||
                      _selectedOrderType.toLowerCase() == 'dine-in',
                  onTap: () {
                    setState(() {
                      _selectedOrderType = 'Table';
                    });
                    if (_selectedBranch != null) {
                      _fetchTablesByBranch(_selectedBranch!.id);
                    }
                  },
                ),
                const SizedBox(width: 24),

                // 2. Dynamic Order Types from API
                if (state.generalData != null &&
                    state.generalData!.orderTypes.isNotEmpty)
                  ...state.generalData!.orderTypes
                      .where(
                        (t) =>
                            !t.value.toLowerCase().contains('dine_in') &&
                            !t.value.toLowerCase().contains('table'),
                      )
                      .map((orderType) {
                        final normalizedSelected = _selectedOrderType
                            .toLowerCase()
                            .replaceAll('-', '_');
                        final normalizedType = orderType.value
                            .toLowerCase()
                            .replaceAll('-', '_');
                        final isSelected =
                            normalizedSelected == normalizedType ||
                            _selectedOrderType == orderType.name;

                        return Padding(
                          padding: const EdgeInsets.only(right: 24),
                          child: _buildOrderTypeTab(
                            orderType.name,
                            isSelected: isSelected,
                            onTap: () {
                              setState(() {
                                _selectedOrderType = orderType.name;
                              });
                              if (_selectedBranch != null) {
                                _fetchOrdersByBranch(_selectedBranch!.id);
                              }
                            },
                          ),
                        );
                      })
                      .toList()
                else if (state.generalData == null) ...[
                  _buildOrderTypeTab(
                    'Takeaway',
                    isSelected: _selectedOrderType == 'Takeaway',
                    onTap: () =>
                        setState(() => _selectedOrderType = 'Takeaway'),
                  ),
                  const SizedBox(width: 24),
                  _buildOrderTypeTab(
                    'Delivery',
                    isSelected: _selectedOrderType == 'Delivery',
                    onTap: () =>
                        setState(() => _selectedOrderType = 'Delivery'),
                  ),
                ],
              ],
            ),
          ),
          const Divider(height: 1, color: Color(0xFFEEEEEE)),
        ],
      ),
    );
  }

  Widget _buildSidebarIcon() {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFD9D9D9)),
      ),
      child: const Icon(
        Icons.chrome_reader_mode_outlined,
        size: 20,
        color: Colors.black87,
      ),
    );
  }

  Widget _buildNewDropdown(String label, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 48,
        constraints: const BoxConstraints(minWidth: 180),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xFFD9D9D9)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: GoogleFonts.lato(
                color: const Color(0xFF595959),
                fontWeight: FontWeight.w500,
                fontSize: 16,
              ),
            ),
            const SizedBox(width: 24),
            const Icon(
              Icons.keyboard_arrow_down,
              size: 20,
              color: Color(0xFF8C8C8C),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildViewChip(String label, {bool isSelected = false}) {
    return GestureDetector(
      onTap: () => setState(() => _selectedView = label),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : const Color(0xFFF5F5F5),
          borderRadius: BorderRadius.circular(12),
          border: isSelected
              ? Border.all(color: AppColors.redColor, width: 1.5)
              : null,
        ),
        child: Text(
          label,
          style: GoogleFonts.lato(
            color: isSelected ? AppColors.redColor : const Color(0xFF595959),
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            fontSize: 16,
          ),
        ),
      ),
    );
  }

  Widget _buildOrderTypeTab(
    String label, {
    bool isSelected = false,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Text(
              label,
              style: GoogleFonts.lato(
                color: isSelected ? Colors.black87 : const Color(0xFF8C8C8C),
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                fontSize: 16,
              ),
            ),
          ),
          if (isSelected)
            Container(height: 3, width: 40, color: AppColors.redColor)
          else
            const SizedBox(height: 3),
        ],
      ),
    );
  }

  void _showPicker({
    required String title,
    required List<String> items,
    required Function(int) onSelect,
  }) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                style: GoogleFonts.lato(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Flexible(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      title: Text(
                        items[index],
                        textAlign: TextAlign.center,
                        style: GoogleFonts.lato(),
                      ),
                      onTap: () {
                        onSelect(index);
                        Navigator.pop(context);
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildGrid(
    SeatingPlanState state,
    List<SeatingPlanTableEntity> filteredTables,
  ) {
    if (_selectedView == 'Items') {
      return _buildItemsGrid(state.posCategories);
    }

    // Orders View Logic
    if (_selectedOrderType.toLowerCase() == 'table' ||
        _selectedOrderType.toLowerCase() == 'dine_in' ||
        _selectedOrderType.toLowerCase() == 'dine-in') {
      if (filteredTables.isEmpty) {
        return _buildNoDataPlaceholder('No Tables Found');
      }

      return LayoutBuilder(
        builder: (context, constraints) {
          double availableWidth = constraints.maxWidth;
          int crossAxisCount = (availableWidth / 300).floor();
          if (crossAxisCount < 1) crossAxisCount = 1;

          return GridView.builder(
            padding: const EdgeInsets.all(24),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              childAspectRatio: 1.5,
              crossAxisSpacing: 24,
              mainAxisSpacing: 24,
            ),
            itemCount: filteredTables.length,
            itemBuilder: (context, index) {
              final table = filteredTables[index];
              return GestureDetector(
                onTap: () => _showTableDetails(table),
                child: _buildTableCard(table),
              );
            },
          );
        },
      );
    }

    // Other order types (Takeaway, Delivery, etc)
    return _buildOrdersList(state.posOrders);
  }

  Widget _buildItemsGrid(List<PosCategoryWithItemsEntity> categories) {
    if (categories.isEmpty) {
      return _buildNoDataPlaceholder('No Items Found');
    }

    return ListView.builder(
      padding: const EdgeInsets.all(24),
      itemCount: categories.length,
      itemBuilder: (context, index) {
        final category = categories[index];
        if (category.menuItems.isEmpty) return const SizedBox.shrink();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              category.name,
              style: GoogleFonts.lato(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF262626),
              ),
            ),
            const SizedBox(height: 16),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 6,
                childAspectRatio: 0.8,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: category.menuItems.length,
              itemBuilder: (context, itemIndex) {
                final item = category.menuItems[itemIndex];
                return _buildMenuItemCard(item);
              },
            ),
            const SizedBox(height: 32),
          ],
        );
      },
    );
  }

  Widget _buildMenuItemCard(PosMenuItemEntity item) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFEDEDED)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(12),
              ),
              child: item.imageUrl != null
                  ? Image.network(
                      item.imageUrl!,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      errorBuilder: (context, error, stackTrace) => Container(
                        color: const Color(0xFFF5F5F5),
                        child: const Icon(Icons.fastfood, color: Colors.grey),
                      ),
                    )
                  : Container(
                      color: const Color(0xFFF5F5F5),
                      child: const Icon(Icons.fastfood, color: Colors.grey),
                    ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.lato(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'USD ${item.price}',
                  style: GoogleFonts.lato(
                    color: AppColors.redColor,
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrdersList(PosOrderListEntity? orderList) {
    if (orderList == null) return _buildNoDataPlaceholder('No Orders Found');

    List<PosOrderEntity> filteredOrders = [];
    final type = _selectedOrderType.toLowerCase().replaceAll('-', '_');

    if (type.contains('takeaway')) {
      filteredOrders = orderList.takeaway;
    } else if (type.contains('dine_in') || type.contains('table')) {
      filteredOrders = orderList.dineIn;
    } else if (type.contains('pick_up')) {
      filteredOrders = orderList.pickUp;
    } else if (type.contains('delivery')) {
      filteredOrders = orderList.delivery;
    }

    if (filteredOrders.isEmpty) {
      return _buildNoDataPlaceholder('No active $type orders');
    }

    return ListView.builder(
      padding: const EdgeInsets.all(24),
      itemCount: filteredOrders.length,
      itemBuilder: (context, index) {
        final order = filteredOrders[index];
        return _buildOrderListItem(order);
      },
    );
  }

  Widget _buildOrderListItem(PosOrderEntity order) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFEDEDED)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFFFEFEF),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.receipt_long, color: AppColors.redColor),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Order #${order.id}',
                  style: GoogleFonts.lato(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Text(
                  '${order.items.length} items . ${order.createdAt}',
                  style: GoogleFonts.lato(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'USD ${order.total}',
                style: GoogleFonts.lato(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: AppColors.redColor,
                ),
              ),
              Container(
                margin: const EdgeInsets.only(top: 4),
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: _getOrderStatusColor(order.status).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  order.status.toUpperCase(),
                  style: GoogleFonts.lato(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: _getOrderStatusColor(order.status),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Color _getOrderStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return Colors.orange;
      case 'completed':
        return Colors.green;
      case 'cancelled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  Widget _buildNoDataPlaceholder(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.inventory_2_outlined, size: 64, color: Colors.grey[300]),
          const SizedBox(height: 16),
          Text(
            message,
            style: GoogleFonts.lato(
              fontSize: 18,
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTableCard(SeatingPlanTableEntity table) {
    Color statusColor;
    String statusText = table.status.toLowerCase();

    switch (statusText) {
      case 'cleaning':
        statusColor = const Color(0xFF1890FF);
        break;
      case 'occupied':
        statusColor = AppColors.redColor;
        break;
      case 'available':
        statusColor = const Color(0xFF52C41A);
        break;
      default:
        statusColor = Colors.grey;
    }

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF9F9F9),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFEDEDED)),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  table.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.lato(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF262626),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                table.status[0].toUpperCase() +
                    table.status.substring(1).toLowerCase(),
                style: GoogleFonts.lato(
                  color: statusColor,
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            'Capacity: ${table.capacity}',
            style: GoogleFonts.lato(
              fontSize: 16,
              color: const Color(0xFF8C8C8C),
              fontWeight: FontWeight.w500,
            ),
          ),
          const Spacer(),
          Text(
            '${table.zone?.name ?? 'Indoor'} . ${table.floor?.name ?? 'floor 1'}',
            style: GoogleFonts.lato(
              fontSize: 14,
              color: const Color(0xFFBFBFBF),
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }

  void _showTableDetails(SeatingPlanTableEntity table) {
    Color statusColor;
    String statusText = table.status.toLowerCase();

    switch (statusText) {
      case 'cleaning':
        statusColor = const Color(0xFF1890FF);
        break;
      case 'occupied':
        statusColor = AppColors.redColor;
        break;
      case 'available':
        statusColor = const Color(0xFF52C41A);
        break;
      default:
        statusColor = Colors.grey;
    }

    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Container(
            width: 450,
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          const Icon(
                            Icons.table_restaurant_outlined,
                            color: Colors.black,
                            size: 24,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              table.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.lato(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFF262626),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    Text(
                      table.status[0].toUpperCase() +
                          table.status.substring(1).toLowerCase(),
                      style: GoogleFonts.lato(
                        color: statusColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Divider(color: Color(0xFFEEEEEE)),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildDetailItem('Capacity', table.capacity ?? '0'),
                    _buildDetailItem('Floor', table.floor?.name ?? 'floor 1'),
                    _buildDetailItem('Zone', table.zone?.name ?? 'Indoor'),
                  ],
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PosOrderScreen(table: table),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.redColor,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      elevation: 0,
                    ),
                    child: Text(
                      'Create Order',
                      style: GoogleFonts.lato(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDetailItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.lato(
            fontSize: 14,
            color: const Color(0xFF8C8C8C),
            fontWeight: FontWeight.w400,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: GoogleFonts.lato(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF262626),
          ),
        ),
      ],
    );
  }
}
