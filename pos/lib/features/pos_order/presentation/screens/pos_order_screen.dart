import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pos/core/utils/widgets/pos_header.dart';
import 'package:pos/features/seating_plan/domain/entities/pos_category_item_entity.dart';
import 'package:pos/features/seating_plan/domain/entities/pos_general_data_entity.dart';
import 'package:pos/features/seating_plan/domain/entities/seating_plan_entity.dart';
import 'package:pos/features/seating_plan/presentation/bloc/seating_plan_bloc.dart';
import 'package:pos/features/seating_plan/presentation/bloc/seating_plan_state.dart';
import 'package:pos/themes/appcolors.dart';

class PosOrderScreen extends StatefulWidget {
  final SeatingPlanTableEntity table;

  const PosOrderScreen({super.key, required this.table});

  @override
  State<PosOrderScreen> createState() => _PosOrderScreenState();
}

class _PosOrderScreenState extends State<PosOrderScreen> {
  String? _selectedCategoryId;
  String? _selectedOrderType;
  String? _selectedPaymentMethod;

  final Map<int, Map<String, dynamic>> _cartItems = {};

  double get _subtotal {
    return _cartItems.values.fold(
      0,
      (sum, item) =>
          sum + (double.parse(item['price'].toString()) * item['quantity']),
    );
  }

  double get _tax => _subtotal * 0.05;
  double get _cgst => _subtotal * 0.05;
  double get _gst => _subtotal * 0.02;
  double get _total => _subtotal + _tax + _cgst + _gst;

  void _addToCart(PosMenuItemEntity item) {
    setState(() {
      if (_cartItems.containsKey(item.id)) {
        _cartItems[item.id]!['quantity']++;
      } else {
        _cartItems[item.id] = {
          'id': item.id,
          'name': item.name,
          'price': item.price,
          'quantity': 1,
        };
      }
    });
  }

  void _removeFromCart(int itemId) {
    setState(() {
      if (_cartItems.containsKey(itemId)) {
        if (_cartItems[itemId]!['quantity'] > 1) {
          _cartItems[itemId]!['quantity']--;
        } else {
          _cartItems.remove(itemId);
        }
      }
    });
  }

  Widget _buildCategoryIcon(String name) {
    switch (name.toLowerCase()) {
      case 'coffee':
        return const Icon(Icons.coffee_outlined, size: 24);
      case 'snacks':
        return const Icon(Icons.lunch_dining_outlined, size: 24);
      case 'chicken':
        return const Icon(Icons.restaurant_outlined, size: 24);
      case 'bread':
        return const Icon(Icons.bakery_dining_outlined, size: 24);
      case 'fish':
        return const Icon(Icons.set_meal_outlined, size: 24);
      case 'dessert':
        return const Icon(Icons.cake_outlined, size: 24);
      case 'drinks':
        return const Icon(Icons.local_cafe_outlined, size: 24);
      case 'egg':
        return const Icon(Icons.egg_alt_outlined, size: 24);
      default:
        return const Icon(Icons.restaurant_menu_outlined, size: 24);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SeatingPlanBloc, SeatingPlanState>(
      builder: (context, state) {
        if (_selectedCategoryId == null && state.posCategories.isNotEmpty) {
          _selectedCategoryId = state.posCategories.first.id.toString();
        }
        if (_selectedOrderType == null &&
            state.generalData != null &&
            state.generalData!.orderTypes.isNotEmpty) {
          _selectedOrderType = state.generalData!.orderTypes.first.value;
        }
        if (_selectedPaymentMethod == null &&
            state.generalData != null &&
            state.generalData!.paymentMethods.isNotEmpty) {
          _selectedPaymentMethod =
              state.generalData!.paymentMethods.first.value;
        }

        return Scaffold(
          backgroundColor: Colors.white,
          body: Column(
            children: [
              const PosHeader(isPushed: true),
              Expanded(
                child: Row(
                  children: [
                    Expanded(
                      flex: 7,
                      child: Column(
                        children: [
                          _buildCategoryGrid(state.posCategories),
                          const Divider(height: 1, color: Color(0xFFF0F0F0)),
                          Expanded(child: _buildItemsGrid(state.posCategories)),
                        ],
                      ),
                    ),
                    _buildCartSidebar(state.generalData),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCategoryGrid(List<PosCategoryWithItemsEntity> categories) {
    return Container(
      constraints: const BoxConstraints(maxHeight: 280),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      color: Colors.white,
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 5,
          childAspectRatio: 1.3,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final cat = categories[index];
          final isSelected = _selectedCategoryId == cat.id.toString();
          return GestureDetector(
            onTap: () =>
                setState(() => _selectedCategoryId = cat.id.toString()),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.redColor
                    : const Color(0xFFF7F7F7),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconTheme(
                    data: IconThemeData(
                      color: isSelected ? Colors.white : Colors.black87,
                      size: 20,
                    ),
                    child: _buildCategoryIcon(cat.name),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        cat.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.lato(
                          color: isSelected ? Colors.white : Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      Text(
                        '${cat.menuItems.length} Items',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.lato(
                          color: isSelected ? Colors.white70 : Colors.black54,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildItemsGrid(List<PosCategoryWithItemsEntity> categories) {
    if (categories.isEmpty) return const SizedBox();

    final selectedCategory = categories
        .cast<PosCategoryWithItemsEntity>()
        .firstWhere(
          (cat) => cat.id.toString() == _selectedCategoryId,
          orElse: () => categories.first,
        );

    return GridView.builder(
      padding: const EdgeInsets.all(24),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 5,
        childAspectRatio: 0.85,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: selectedCategory.menuItems.length,
      itemBuilder: (context, index) {
        final item = selectedCategory.menuItems[index];
        final isHighlighted = index == 0;
        return _buildItemCard(item, isHighlighted);
      },
    );
  }

  Widget _buildItemCard(PosMenuItemEntity item, bool isHighlighted) {
    return GestureDetector(
      onTap: () => _addToCart(item),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isHighlighted
              ? const Color(0xFFFFF1F0)
              : const Color(0xFFF7F7F7),
          borderRadius: BorderRadius.circular(8),
          border: isHighlighted ? Border.all(color: AppColors.redColor) : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Order -> Kitchen',
              style: GoogleFonts.lato(fontSize: 10, color: Colors.black54),
            ),
            const SizedBox(height: 12),
            Text(
              item.name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.lato(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            Text(
              '\$${item.price}',
              style: GoogleFonts.lato(
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
            const Spacer(),
            Container(
              height: 36,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  GestureDetector(
                    onTap: () => _addToCart(item),
                    child: const Icon(
                      Icons.add,
                      size: 16,
                      color: Colors.black54,
                    ),
                  ),
                  Text(
                    '${_cartItems[item.id]?['quantity'] ?? 0}',
                    style: GoogleFonts.lato(fontWeight: FontWeight.bold),
                  ),
                  GestureDetector(
                    onTap: () => _removeFromCart(item.id),
                    child: const Icon(
                      Icons.remove,
                      size: 16,
                      color: Colors.black54,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCartSidebar(PosGeneralDataEntity? generalData) {
    return Container(
      width: 350,
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(left: BorderSide(color: Color(0xFFF0F0F0))),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColors.redColor),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.table_restaurant,
                              color: AppColors.redColor,
                              size: 14,
                            ),
                            const SizedBox(width: 4),
                            Flexible(
                              child: Text(
                                'Table ${widget.table.name}',
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.lato(
                                  color: AppColors.redColor,
                                  fontSize: 11,
                                ),
                              ),
                            ),
                            const Icon(
                              Icons.keyboard_arrow_down,
                              color: AppColors.redColor,
                              size: 14,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      flex: 2,
                      child: _buildCartIconBtn(
                        Icons.shopping_bag_outlined,
                        'Takeaway',
                      ),
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      flex: 2,
                      child: _buildCartIconBtn(
                        Icons.local_shipping_outlined,
                        'Delivery',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5F5F5),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Counter', style: GoogleFonts.lato()),
                      const Icon(Icons.keyboard_arrow_down, size: 18),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _cartItems.length,
              itemBuilder: (context, index) {
                final itemId = _cartItems.keys.elementAt(index);
                final item = _cartItems[itemId]!;
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () => setState(() => _cartItems.remove(itemId)),
                        child: const Icon(
                          Icons.delete_outline,
                          color: Colors.black45,
                          size: 18,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          '${item['name']} x${item['quantity']}',
                          style: GoogleFonts.lato(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                          ),
                        ),
                      ),
                      Text(
                        '\$${(double.parse(item['price'].toString()) * item['quantity']).toStringAsFixed(2)}',
                        style: GoogleFonts.lato(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          const Divider(
            height: 1,
            color: Color(0xFFE0E0E0),
            thickness: 1,
            indent: 16,
            endIndent: 16,
          ),
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                _summaryRow('Subtotal', '\$${_subtotal.toStringAsFixed(2)}'),
                _summaryRow('Tax 5%', '\$${_tax.toStringAsFixed(2)}'),
                _summaryRow('CGST 5%', '\$${_cgst.toStringAsFixed(2)}'),
                _summaryRow('GST 5%', '\$${_gst.toStringAsFixed(2)}'),
                const SizedBox(height: 16),
                const Divider(height: 1, color: Color(0xFFE0E0E0)),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Total',
                      style: GoogleFonts.lato(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '\$${_total.toStringAsFixed(2)}',
                      style: GoogleFonts.lato(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Payment Method',
                    style: GoogleFonts.lato(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: (generalData?.paymentMethods ?? []).map((method) {
                    final isSelected = _selectedPaymentMethod == method.value;
                    return Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: _buildPayBtn(
                          _getPaymentMethodIcon(method.value),
                          method.name,
                          isSelected: isSelected,
                          onTap: () => setState(
                            () => _selectedPaymentMethod = method.value,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.redColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      elevation: 0,
                    ),
                    child: Text(
                      'Place Order',
                      style: GoogleFonts.lato(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCartIconBtn(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFF3F3F3),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 14, color: Colors.black45),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.lato(fontSize: 10, color: Colors.black87),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPayBtn(
    IconData icon,
    String label, {
    bool isSelected = false,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 60,
        decoration: BoxDecoration(
          color: isSelected ? Colors.transparent : Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? AppColors.redColor : const Color(0xFFE0E0E0),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isSelected ? AppColors.redColor : Colors.black87,
              size: 24,
            ),
            const SizedBox(height: 4),
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.lato(
                  fontSize: 10,
                  color: isSelected ? AppColors.redColor : Colors.black54,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getPaymentMethodIcon(String value) {
    switch (value.toLowerCase()) {
      case 'cash':
        return Icons.payments_outlined;
      case 'card':
        return Icons.credit_card_outlined;
      default:
        return Icons.account_balance_wallet_outlined;
    }
  }

  Widget _summaryRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: GoogleFonts.lato(color: Colors.black54, fontSize: 16),
          ),
          Text(
            value,
            style: GoogleFonts.lato(fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ],
      ),
    );
  }
}
