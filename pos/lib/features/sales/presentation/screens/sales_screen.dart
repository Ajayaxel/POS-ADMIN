import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pos/core/utils/widgets/app_loader.dart';
import 'package:pos/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:pos/features/auth/presentation/bloc/auth_state.dart';
import 'package:pos/features/sales/domain/entities/order_entity.dart';
import 'package:pos/features/sales/presentation/bloc/sales_bloc.dart';
import 'package:pos/features/sales/presentation/bloc/sales_event.dart';
import 'package:pos/features/sales/presentation/bloc/sales_state.dart';
import 'package:pos/themes/appcolors.dart';
import 'package:intl/intl.dart';

class SalesScreen extends StatefulWidget {
  const SalesScreen({super.key});

  @override
  State<SalesScreen> createState() => _SalesScreenState();
}

class _SalesScreenState extends State<SalesScreen> {
  bool isOrdersSelected = true;
  final ScrollController _scrollController = ScrollController();
  List<BranchEntity> _branches = [];
  BranchEntity? _selectedBranch;

  @override
  void initState() {
    super.initState();
    _fetchBranches();
    _fetchOrders();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      final state = context.read<SalesBloc>().state;
      if (state is OrdersLoaded && state.hasMore) {
        _fetchOrders(page: state.currentPage + 1, isLoadMore: true);
      }
    }
  }

  void _fetchBranches() {
    final uniqueId = _getUniqueId();
    if (uniqueId != null) {
      context.read<SalesBloc>().add(GetBranchesRequested(uniqueId));
    }
  }

  String? _getUniqueId() {
    final authState = context.read<AuthBloc>().state;
    if (authState is LoginSuccess) return authState.uniqueId;
    if (authState is Authenticated) return authState.uniqueId;
    if (authState is FindOrganizationSuccess)
      return authState.organization.uniqueId;
    return null;
  }

  void _fetchOrders({int page = 1, bool isLoadMore = false}) {
    final uniqueId = _getUniqueId();
    if (uniqueId != null) {
      context.read<SalesBloc>().add(
        GetOrdersRequested(
          uniqueId: uniqueId,
          branchId: _selectedBranch?.id ?? 1,
          page: page,
          isLoadMore: isLoadMore,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SalesBloc, SalesState>(
      listener: (context, state) {
        if (state is BranchesLoaded) {
          setState(() {
            _branches = state.branches;
            if (_branches.isNotEmpty && _selectedBranch == null) {
              // Optionally auto-select first branch or keep "All"
              // _selectedBranch = _branches.first;
              // _fetchOrders();
            }
          });
        }
      },
      child: LayoutBuilder(
        builder: (context, constraints) {
          bool isMobile = constraints.maxWidth < 768;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(isMobile),
              const SizedBox(height: 10),
              Expanded(child: _buildSalesTable(constraints.maxWidth)),
            ],
          );
        },
      ),
    );
  }

  Widget _buildHeader(bool isMobile) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Sales',
            style: GoogleFonts.lato(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              // Tabs Container
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFF9FAFB),
                  borderRadius: BorderRadius.circular(4),
                ),
                padding: const EdgeInsets.all(4),
                child: Row(
                  children: [
                    _buildTab('Orders', isOrdersSelected, () {
                      setState(() => isOrdersSelected = true);
                    }),
                    _buildTab('Manage Reasons', !isOrdersSelected, () {
                      setState(() => isOrdersSelected = false);
                    }),
                  ],
                ),
              ),
              const Spacer(),
              // Search Bar
              Container(
                width: isMobile ? 160 : 280,
                height: 42,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: const Color(0xFFF9FAFB),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.search, color: Colors.black87, size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Search',
                          hintStyle: GoogleFonts.lato(
                            color: const Color(0xFFBFBFBF),
                            fontSize: 14,
                          ),
                          border: InputBorder.none,
                          isDense: true,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              // Filter Button
              GestureDetector(
                onTap: () => _showFilterDialog(context),
                child: Container(
                  height: 42,
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF9FAFB),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Row(
                    children: [
                      Text(
                        'Filter: ${_selectedBranch?.name ?? "All"}',
                        style: GoogleFonts.lato(
                          color: Colors.black,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(width: 6),
                      const Icon(
                        Icons.keyboard_arrow_down,
                        color: Colors.black54,
                        size: 18,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTab(String label, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(4),
          border: isSelected
              ? Border.all(color: AppColors.redColor, width: 1)
              : null,
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.03),
                    spreadRadius: 0,
                    blurRadius: 1,
                    offset: const Offset(0, 1),
                  ),
                ]
              : null,
        ),
        child: Text(
          label,
          style: GoogleFonts.lato(
            color: isSelected ? AppColors.redColor : const Color(0xFF8C8C8C),
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  void _showFilterDialog(BuildContext context) {
    BranchEntity? tempSelectedBranch = _selectedBranch;

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return Dialog(
              backgroundColor: Colors.white,
              surfaceTintColor: Colors.white,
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
                    Text(
                      'Filter',
                      style: GoogleFonts.lato(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 20),
                    _buildBranchDropdown(
                      tempSelectedBranch,
                      (branch) =>
                          setDialogState(() => tempSelectedBranch = branch),
                    ),
                    const SizedBox(height: 12),
                    _buildFilterDropdown('Status'),
                    const SizedBox(height: 12),
                    _buildFilterDropdown('Type'),
                    const SizedBox(height: 12),
                    _buildFilterDropdown('Payment Status'),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(child: _buildFilterDatePicker('From date')),
                        const SizedBox(width: 12),
                        Expanded(child: _buildFilterDatePicker('To date')),
                      ],
                    ),
                    const SizedBox(height: 30),
                    Row(
                      children: [
                        Expanded(
                          child: _buildFilterButton(
                            'Cancel',
                            onTap: () => Navigator.pop(context),
                            isSecondary: true,
                          ),
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: _buildFilterButton(
                            'Apply',
                            onTap: () {
                              setState(() {
                                _selectedBranch = tempSelectedBranch;
                              });
                              _fetchOrders();
                              Navigator.pop(context);
                            },
                            isSecondary: false,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildBranchDropdown(
    BranchEntity? selected,
    void Function(BranchEntity?) onChanged,
  ) {
    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<BranchEntity>(
          value: selected,
          isExpanded: true,
          hint: Text(
            'Select Branch',
            style: GoogleFonts.lato(color: Colors.grey[500], fontSize: 14),
          ),
          icon: const Icon(Icons.keyboard_arrow_down, color: Colors.black54),
          items: [
            const DropdownMenuItem<BranchEntity>(
              value: null,
              child: Text('All Branches'),
            ),
            ..._branches.map((branch) {
              return DropdownMenuItem<BranchEntity>(
                value: branch,
                child: Text(branch.name),
              );
            }),
          ],
          onChanged: onChanged,
        ),
      ),
    );
  }

  Widget _buildFilterDropdown(String hint) {
    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            hint,
            style: GoogleFonts.lato(color: Colors.grey[500], fontSize: 14),
          ),
          const Icon(
            Icons.keyboard_arrow_down,
            color: Colors.black54,
            size: 20,
          ),
        ],
      ),
    );
  }

  Widget _buildFilterDatePicker(String hint) {
    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Row(
        children: [
          Icon(
            Icons.calendar_today_outlined,
            color: Colors.grey[600],
            size: 18,
          ),
          const SizedBox(width: 10),
          Text(
            hint,
            style: GoogleFonts.lato(color: Colors.grey[500], fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterButton(
    String label, {
    required VoidCallback onTap,
    required bool isSecondary,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 48,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSecondary ? const Color(0xFFFFF1F0) : AppColors.redColor,
          borderRadius: BorderRadius.circular(8),
          border: isSecondary ? Border.all(color: AppColors.redColor) : null,
        ),
        child: Text(
          label,
          style: GoogleFonts.lato(
            color: isSecondary ? AppColors.redColor : Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
    );
  }

  Widget _buildSalesTable(double screenWidth) {
    final columns = [
      'Customer',
      'Branch',
      'Type',
      'Status',
      'Payment Status',
      'Mode',
      'Amount',
      'Cashier',
      'Created At',
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Column(
        children: [
          // Table Header
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
            decoration: const BoxDecoration(color: Color(0xFFF9FAFB)),
            child: Row(
              children: columns.map((col) {
                return Expanded(
                  flex: _getColumnFlex(col),
                  child: Text(
                    col,
                    style: GoogleFonts.lato(
                      color: Colors.black87,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          // Table Rows
          Expanded(
            child: BlocBuilder<SalesBloc, SalesState>(
              builder: (context, state) {
                if (state is OrdersLoading) {
                  return const Center(child: AppLoader());
                } else if (state is SalesError) {
                  return Center(child: Text(state.message));
                } else if (state is OrdersLoaded ||
                    state is OrdersLoadingMore) {
                  final orders = state is OrdersLoaded
                      ? state.orders
                      : (state as OrdersLoadingMore).currentOrders;
                  final isLoadingMore = state is OrdersLoadingMore;

                  if (orders.isEmpty) {
                    return const Center(child: Text('No orders found'));
                  }

                  return ListView.builder(
                    controller: _scrollController,
                    itemCount: orders.length + (isLoadingMore ? 1 : 0),
                    padding: EdgeInsets.zero,
                    itemBuilder: (context, index) {
                      if (index < orders.length) {
                        return _buildTableRow(orders[index]);
                      } else {
                        return const Padding(
                          padding: EdgeInsets.all(16.0),
                          child: Center(child: AppLoader()),
                        );
                      }
                    },
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTableRow(OrderEntity order) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey[200]!)),
      ),
      child: Row(
        children: [
          Expanded(
            flex: _getColumnFlex('Customer'),
            child: Text(
              order.customerPhone ?? order.customerName ?? 'N/A',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.lato(fontSize: 13, color: Colors.grey[700]),
            ),
          ),
          Expanded(
            flex: _getColumnFlex('Branch'),
            child: Text(
              order.branch?.name ?? 'N/A',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.lato(fontSize: 13, color: Colors.grey[700]),
            ),
          ),
          Expanded(
            flex: _getColumnFlex('Type'),
            child: Text(
              order.orderType,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.lato(fontSize: 13, color: Colors.grey[700]),
            ),
          ),
          Expanded(
            flex: _getColumnFlex('Status'),
            child: _buildBadge(
              order.status,
              _getStatusBgColor(order.status),
              _getStatusTextColor(order.status),
            ),
          ),
          Expanded(
            flex: _getColumnFlex('Payment Status'),
            child: _buildBadge(
              order.paymentStatus ?? 'Pending',
              _getPaymentStatusBgColor(order.paymentStatus),
              _getPaymentStatusTextColor(order.paymentStatus),
            ),
          ),
          Expanded(
            flex: _getColumnFlex('Mode'),
            child: _buildBadge(
              order.paymentMethod ?? 'N/A',
              const Color(0xFFE6F7FF),
              const Color(0xFF1890FF),
            ),
          ),
          Expanded(
            flex: _getColumnFlex('Amount'),
            child: Text(
              '₹${order.total}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.lato(
                fontSize: 13,
                color: Colors.grey[700],
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            flex: _getColumnFlex('Cashier'),
            child: Text(
              order.cashierName ?? 'N/A',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.lato(fontSize: 13, color: Colors.grey[700]),
            ),
          ),
          Expanded(
            flex: _getColumnFlex('Created At'),
            child: Text(
              DateFormat('yyyy-MM-dd').format(order.createdAt),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.lato(fontSize: 13, color: Colors.grey[700]),
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusBgColor(String status) {
    switch (status.toLowerCase()) {
      case 'completed':
        return const Color(0xFFF6FFED);
      case 'confirmed':
        return const Color(0xFFFFF7E6);
      case 'pending':
        return const Color(0xFFFFF1F0);
      case 'occupied':
        return const Color(0xFFE6F7FF);
      default:
        return const Color(0xFFF9FAFB);
    }
  }

  Color _getStatusTextColor(String status) {
    switch (status.toLowerCase()) {
      case 'completed':
        return const Color(0xFF52C41A);
      case 'confirmed':
        return const Color(0xFFFA8C16);
      case 'pending':
        return const Color(0xFFF5222D);
      case 'occupied':
        return const Color(0xFF1890FF);
      default:
        return Colors.black87;
    }
  }

  Color _getPaymentStatusBgColor(String? status) {
    if (status == null) return const Color(0xFFFFF1F0);
    switch (status.toLowerCase()) {
      case 'completed':
        return const Color(0xFFF6FFED);
      case 'pending':
        return const Color(0xFFFFF1F0);
      default:
        return const Color(0xFFF9FAFB);
    }
  }

  Color _getPaymentStatusTextColor(String? status) {
    if (status == null) return const Color(0xFFF5222D);
    switch (status.toLowerCase()) {
      case 'completed':
        return const Color(0xFF52C41A);
      case 'pending':
        return const Color(0xFFF5222D);
      default:
        return Colors.black87;
    }
  }

  Widget _buildBadge(String text, Color bgColor, Color textColor) {
    return UnconstrainedBox(
      alignment: Alignment.centerLeft,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Text(
          text,
          style: GoogleFonts.lato(
            color: textColor,
            fontSize: 13,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  int _getColumnFlex(String columnName) {
    switch (columnName) {
      case 'Customer':
        return 3;
      case 'Payment Status':
        return 3;
      case 'Branch':
      case 'Type':
      case 'Status':
      case 'Mode':
      case 'Amount':
      case 'Cashier':
      case 'Created At':
      case 'Action':
        return 2;
      default:
        return 2;
    }
  }
}
