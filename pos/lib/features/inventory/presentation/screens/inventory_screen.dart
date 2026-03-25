import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pos/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:pos/features/auth/presentation/bloc/auth_state.dart';
import 'package:pos/features/inventory/presentation/bloc/inventory_bloc.dart';
import 'package:pos/features/inventory/presentation/bloc/inventory_event.dart';
import 'package:pos/features/inventory/presentation/bloc/inventory_state.dart';
import 'package:pos/themes/appcolors.dart';
import 'package:pos/core/utils/widgets/app_loader.dart';
import 'package:pos/core/utils/widgets/app_toast.dart';
import 'package:pos/core/utils/widgets/delete_dialog.dart';
import 'package:pos/features/inventory/domain/entities/unit_entity.dart';
import 'package:pos/features/inventory/domain/entities/supplier_entity.dart';
import 'package:pos/features/inventory/domain/entities/ingredient_entity.dart';
import 'package:pos/features/inventory/domain/entities/purchase_entity.dart';
import 'package:pos/features/inventory/domain/entities/purchase_item_entity.dart';
import 'package:intl/intl.dart';

class InventoryScreen extends StatefulWidget {
  const InventoryScreen({super.key});

  @override
  State<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends State<InventoryScreen> {
  int _selectedTabIndex = 0;
  final List<String> _tabs = ['Units', 'Suppliers', 'Ingredients', 'Purchase'];

  @override
  void initState() {
    super.initState();
    _fetchData();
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

  void _fetchData() {
    final uniqueId = _getUniqueId();
    if (uniqueId != null) {
      if (_selectedTabIndex == 0) {
        context.read<InventoryBloc>().add(
          GetUnitsRequested(uniqueId: uniqueId),
        );
      } else if (_selectedTabIndex == 1) {
        context.read<InventoryBloc>().add(
          GetSuppliersRequested(uniqueId: uniqueId),
        );
      } else if (_selectedTabIndex == 2) {
        context.read<InventoryBloc>().add(
          GetIngredientsRequested(uniqueId: uniqueId),
        );
      } else if (_selectedTabIndex == 3) {
        context.read<InventoryBloc>().add(
          GetPurchasesRequested(uniqueId: uniqueId),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isMobile = constraints.maxWidth < 768;
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(isMobile),
              const SizedBox(height: 24),
              _buildTabs(),
              const SizedBox(height: 24),
              _buildSummaryCards(isMobile),
              const SizedBox(height: 24),
              Expanded(
                child: BlocConsumer<InventoryBloc, InventoryState>(
                  listener: (context, state) {
                    if (state is InventoryActionSuccess) {
                      AppToast.showSuccess(context, state.message);
                    } else if (state is InventoryError) {
                      AppToast.showError(context, state.message);
                    }
                  },
                  buildWhen: (previous, current) {
                    return current is! InventoryActionSuccess &&
                        current is! PurchaseFormDataLoaded &&
                        current is! SupplierFormDataLoaded &&
                        current is! IngredientFormDataLoaded &&
                        current is! UnitFormDataLoaded;
                  },
                  builder: (context, state) {
                    if (state is InventoryLoading) {
                      return const Center(child: AppLoader());
                    } else if (state is UnitsLoaded) {
                      return _buildInventoryTable(
                        constraints.maxWidth,
                        state.units,
                      );
                    } else if (state is SuppliersLoaded) {
                      return _buildSupplierTable(
                        constraints.maxWidth,
                        state.suppliers,
                      );
                    } else if (state is IngredientsLoaded) {
                      return _buildIngredientsTable(
                        constraints.maxWidth,
                        state.ingredients,
                      );
                    } else if (state is PurchasesLoaded) {
                      return _buildPurchasesTable(
                        constraints.maxWidth,
                        state.purchases,
                      );
                    } else if (state is InventoryError) {
                      final bloc = context.read<InventoryBloc>();
                      if (_selectedTabIndex == 0 && bloc.units.isNotEmpty) {
                        return _buildInventoryTable(
                          constraints.maxWidth,
                          bloc.units,
                        );
                      } else if (_selectedTabIndex == 1 &&
                          bloc.suppliers.isNotEmpty) {
                        return _buildSupplierTable(
                          constraints.maxWidth,
                          bloc.suppliers,
                        );
                      } else if (_selectedTabIndex == 2 &&
                          bloc.ingredients.isNotEmpty) {
                        return _buildIngredientsTable(
                          constraints.maxWidth,
                          bloc.ingredients,
                        );
                      } else if (_selectedTabIndex == 3 &&
                          bloc.purchases.isNotEmpty) {
                        return _buildPurchasesTable(
                          constraints.maxWidth,
                          bloc.purchases,
                        );
                      }
                      return Center(child: Text(state.message));
                    }
                    final bloc = context.read<InventoryBloc>();
                    if (_selectedTabIndex == 0 && bloc.units.isNotEmpty) {
                      return _buildInventoryTable(
                        constraints.maxWidth,
                        bloc.units,
                      );
                    } else if (_selectedTabIndex == 1 &&
                        bloc.suppliers.isNotEmpty) {
                      return _buildSupplierTable(
                        constraints.maxWidth,
                        bloc.suppliers,
                      );
                    } else if (_selectedTabIndex == 2 &&
                        bloc.ingredients.isNotEmpty) {
                      return _buildIngredientsTable(
                        constraints.maxWidth,
                        bloc.ingredients,
                      );
                    } else if (_selectedTabIndex == 3 &&
                        bloc.purchases.isNotEmpty) {
                      return _buildPurchasesTable(
                        constraints.maxWidth,
                        bloc.purchases,
                      );
                    }

                    return Center(
                      child: Text(
                        'Select a tab to view data',
                        style: GoogleFonts.lato(color: Colors.grey),
                      ),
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

  Widget _buildHeader(bool isMobile) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Inventory',
          style: GoogleFonts.lato(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        Row(
          children: [
            Container(
              width: isMobile ? 150 : 280,
              height: 42,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: const Color(0xFFF9FAFB),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Row(
                children: [
                  const Icon(Icons.search, color: Color(0xFF8C8C8C), size: 20),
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
            Container(
              height: 42,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: const Color(0xFFF9FAFB),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Row(
                children: [
                  Text(
                    'Filter: All',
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
          ],
        ),
      ],
    );
  }

  Widget _buildTabs() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF9FAFB),
        borderRadius: BorderRadius.circular(6),
      ),
      padding: const EdgeInsets.all(4),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(_tabs.length, (index) {
          bool isSelected = _selectedTabIndex == index;
          return GestureDetector(
            onTap: () {
              setState(() => _selectedTabIndex = index);
              _fetchData();
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 10),
              decoration: BoxDecoration(
                color: isSelected ? Colors.white : Colors.transparent,
                borderRadius: BorderRadius.circular(4),
                border: isSelected
                    ? Border.all(color: AppColors.redColor, width: 1)
                    : null,
              ),
              child: Text(
                _tabs[index],
                style: GoogleFonts.lato(
                  color: isSelected
                      ? AppColors.redColor
                      : const Color(0xFF8C8C8C),
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                  fontSize: 15,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildSummaryCards(bool isMobile) {
    return Row(
      children: [
        Expanded(
          child: _buildSummaryCard(
            title: 'Total Items',
            value: '285 SKUs',
            icon: Icons.inventory_2_outlined,
            iconColor: Colors.green,
            iconBg: const Color(0xFFF6FFED),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildSummaryCard(
            title: 'Low Stock',
            value: '7 Items',
            icon: Icons.warning_amber_rounded,
            iconColor: Colors.red,
            iconBg: const Color(0xFFFFF1F0),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildSummaryCard(
            title: 'Inventory Value',
            value: '₹2,45,680',
            icon: Icons.account_balance_wallet_outlined,
            iconColor: Colors.blue,
            iconBg: const Color(0xFFE6F7FF),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: InkWell(
            onTap: _showAddItemDialog,
            child: Container(
              height: 100,
              decoration: BoxDecoration(
                color: AppColors.redColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(
                  '+ Add Item',
                  style: GoogleFonts.lato(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryCard({
    required String title,
    required String value,
    required IconData icon,
    required Color iconColor,
    required Color iconBg,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFF9FAFB),
        borderRadius: BorderRadius.circular(8),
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
                  color: const Color(0xFF595959),
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Icon(icon, color: iconColor, size: 20),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: GoogleFonts.lato(
              color: Colors.black,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInventoryTable(double width, List units) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
          decoration: const BoxDecoration(
            color: Color(0xFFF9FAFB),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(8),
              topRight: Radius.circular(8),
            ),
          ),
          child: Row(
            children: [
              Expanded(flex: 3, child: _buildHeaderText('Name')),
              Expanded(flex: 2, child: _buildHeaderText('Short Name')),
              Expanded(flex: 2, child: _buildHeaderText('Precision')),
              Expanded(flex: 2, child: _buildHeaderText('Symbol')),
              Expanded(flex: 2, child: _buildHeaderText('Type')),
              Expanded(flex: 1, child: _buildHeaderText('Action')),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: units.length,
            itemBuilder: (context, index) {
              return _buildUnitRow(units[index]);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSupplierTable(double width, List suppliers) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
          decoration: const BoxDecoration(
            color: Color(0xFFF9FAFB),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(8),
              topRight: Radius.circular(8),
            ),
          ),
          child: Row(
            children: [
              Expanded(flex: 3, child: _buildHeaderText('Supplier Name')),
              Expanded(flex: 3, child: _buildHeaderText('Email')),
              Expanded(flex: 2, child: _buildHeaderText('Phone')),
              Expanded(flex: 4, child: _buildHeaderText('Address')),
              Expanded(flex: 1, child: _buildHeaderText('Action')),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: suppliers.length,
            itemBuilder: (context, index) {
              return _buildSupplierRow(suppliers[index]);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildHeaderText(String text) {
    return Text(
      text,
      style: GoogleFonts.lato(
        color: Colors.black,
        fontWeight: FontWeight.bold,
        fontSize: 14,
      ),
    );
  }

  Widget _buildUnitRow(dynamic unit) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFF0F0F0))),
      ),
      child: Row(
        children: [
          Expanded(flex: 3, child: _buildRowText(unit.name ?? '-')),
          Expanded(flex: 2, child: _buildRowText(unit.shortName ?? '-')),
          Expanded(flex: 2, child: _buildRowText(unit.precision ?? '-')),
          Expanded(flex: 2, child: _buildRowText(unit.symbol ?? '-')),
          Expanded(flex: 2, child: _buildRowText(unit.type ?? '-')),
          Expanded(
            flex: 1,
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => _showEditUnitDialog(unit),
                  child: Icon(
                    Icons.edit_outlined,
                    color: Colors.blue[400],
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                GestureDetector(
                  onTap: () => DeleteDialog.show(
                    context,
                    title: 'Delete Unit',
                    content: 'Are you sure you want to delete this unit?',
                    onConfirm: () {
                      final uid = _getUniqueId();
                      if (uid != null) {
                        context.read<InventoryBloc>().add(
                          DeleteUnitRequested(uniqueId: uid, unitId: unit.id),
                        );
                      }
                    },
                  ),
                  child: Icon(
                    Icons.delete_outline,
                    color: Colors.red[400],
                    size: 20,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSupplierRow(dynamic supplier) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFF0F0F0))),
      ),
      child: Row(
        children: [
          Expanded(flex: 3, child: _buildRowText(supplier.name ?? '-')),
          Expanded(flex: 3, child: _buildRowText(supplier.email ?? '-')),
          Expanded(flex: 2, child: _buildRowText(supplier.phone ?? '-')),
          Expanded(flex: 4, child: _buildRowText(supplier.address ?? '-')),
          Expanded(
            flex: 1,
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => _showEditSupplierDialog(supplier),
                  child: Icon(
                    Icons.edit_outlined,
                    color: Colors.blue[400],
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                GestureDetector(
                  onTap: () => DeleteDialog.show(
                    context,
                    title: 'Delete Supplier',
                    content: 'Are you sure you want to delete this supplier?',
                    onConfirm: () {
                      final uid = _getUniqueId();
                      if (uid != null) {
                        context.read<InventoryBloc>().add(
                          DeleteSupplierRequested(
                            uniqueId: uid,
                            supplierId: supplier.id,
                          ),
                        );
                      }
                    },
                  ),
                  child: Icon(
                    Icons.delete_outline,
                    color: Colors.red[400],
                    size: 20,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIngredientsTable(double width, List ingredients) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
          decoration: const BoxDecoration(
            color: Color(0xFFF9FAFB),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(8),
              topRight: Radius.circular(8),
            ),
          ),
          child: Row(
            children: [
              Expanded(flex: 3, child: _buildHeaderText('Name')),
              Expanded(flex: 2, child: _buildHeaderText('Unit')),
              Expanded(flex: 2, child: _buildHeaderText('Stock')),
              Expanded(flex: 2, child: _buildHeaderText('Cost/Unit')),
              Expanded(flex: 2, child: _buildHeaderText('Returnable')),
              Expanded(flex: 1, child: _buildHeaderText('Action')),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: ingredients.length,
            itemBuilder: (context, index) {
              return _buildIngredientRow(ingredients[index]);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildIngredientRow(dynamic ingredient) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFF0F0F0))),
      ),
      child: Row(
        children: [
          Expanded(flex: 3, child: _buildRowText(ingredient.name ?? '-')),
          Expanded(flex: 2, child: _buildRowText(ingredient.unit?.name ?? '-')),
          Expanded(
            flex: 2,
            child: _buildRowText(ingredient.stock?.toString() ?? '0'),
          ),
          Expanded(
            flex: 2,
            child: _buildRowText(
              ingredient.costPerUnit != null
                  ? '${ingredient.currency?.currencySymbol ?? '₹'}${ingredient.costPerUnit}'
                  : '-',
            ),
          ),
          Expanded(
            flex: 2,
            child: _buildRowText(ingredient.returnable ? 'Yes' : 'No'),
          ),
          Expanded(
            flex: 1,
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => _showEditIngredientDialog(ingredient),
                  child: Icon(
                    Icons.edit_outlined,
                    color: Colors.blue[400],
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                GestureDetector(
                  onTap: () => DeleteDialog.show(
                    context,
                    title: 'Delete Ingredient',
                    content: 'Are you sure you want to delete this ingredient?',
                    onConfirm: () {
                      final uid = _getUniqueId();
                      if (uid != null) {
                        context.read<InventoryBloc>().add(
                          DeleteIngredientRequested(
                            uniqueId: uid,
                            ingredientId: ingredient.id,
                          ),
                        );
                      }
                    },
                  ),
                  child: Icon(
                    Icons.delete_outline,
                    color: Colors.red[400],
                    size: 20,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPurchasesTable(double width, List purchases) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
          decoration: const BoxDecoration(
            color: Color(0xFFF9FAFB),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(8),
              topRight: Radius.circular(8),
            ),
          ),
          child: Row(
            children: [
              Expanded(flex: 2, child: _buildHeaderText('Reference No')),
              Expanded(flex: 3, child: _buildHeaderText('Supplier')),
              Expanded(flex: 2, child: _buildHeaderText('Branch')),
              Expanded(flex: 2, child: _buildHeaderText('Status')),
              Expanded(flex: 2, child: _buildHeaderText('Total')),
              Expanded(flex: 1, child: _buildHeaderText('Action')),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: purchases.length,
            itemBuilder: (context, index) {
              return _buildPurchaseRow(purchases[index]);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildPurchaseRow(dynamic purchase) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFF0F0F0))),
      ),
      child: Row(
        children: [
          Expanded(flex: 2, child: _buildRowText(purchase.referenceNo ?? '-')),
          Expanded(
            flex: 3,
            child: _buildRowText(purchase.supplier?.name ?? '-'),
          ),
          Expanded(flex: 2, child: _buildRowText(purchase.branch?.name ?? '-')),
          Expanded(
            flex: 2,
            child: _buildRowText(purchase.status?.toUpperCase() ?? '-'),
          ),
          Expanded(
            flex: 2,
            child: _buildRowText(
              '${purchase.currency?.currencySymbol ?? '₹'}${purchase.total ?? '0.00'}',
            ),
          ),
          Expanded(
            flex: 1,
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => _showEditPurchaseDialog(purchase),
                  child: Icon(
                    Icons.edit_outlined,
                    color: Colors.blue[400],
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                GestureDetector(
                  onTap: () => DeleteDialog.show(
                    context,
                    title: 'Delete Purchase',
                    content: 'Are you sure you want to delete this purchase?',
                    onConfirm: () {
                      final uid = _getUniqueId();
                      if (uid != null) {
                        context.read<InventoryBloc>().add(
                          DeletePurchaseRequested(
                            uniqueId: uid,
                            purchaseId: purchase.id,
                          ),
                        );
                      }
                    },
                  ),
                  child: Icon(
                    Icons.delete_outline,
                    color: Colors.red[400],
                    size: 20,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _fetchUnitFormData() {
    final uniqueId = _getUniqueId();
    if (uniqueId != null) {
      context.read<InventoryBloc>().add(
        GetUnitFormDataRequested(uniqueId: uniqueId),
      );
    }
  }

  void _showAddItemDialog() {
    if (_selectedTabIndex == 0) {
      _showAddUnitDialog();
    } else if (_selectedTabIndex == 1) {
      _showAddSupplierDialog();
    } else if (_selectedTabIndex == 2) {
      _showAddIngredientDialog();
    } else if (_selectedTabIndex == 3) {
      _showAddPurchaseDialog();
    } else {
      AppToast.showError(
        context,
        'Add functionality for this tab is not implemented yet.',
      );
    }
  }

  void _showAddUnitDialog() {
    final nameController = TextEditingController();
    final shortNameController = TextEditingController();
    final precisionController = TextEditingController();
    final symbolController = TextEditingController();
    String? selectedType;
    bool isActive = true;

    _fetchUnitFormData();

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return Dialog(
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Container(
                width: 500,
                padding: const EdgeInsets.all(32),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Add New Unit',
                            style: GoogleFonts.lato(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          IconButton(
                            onPressed: () => Navigator.pop(context),
                            icon: const Icon(Icons.close),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      _buildDialogTextField('Name', nameController, ''),
                      const SizedBox(height: 16),
                      _buildDialogTextField(
                        'Short Name',
                        shortNameController,
                        '',
                      ),
                      const SizedBox(height: 16),
                      _buildDialogTextField(
                        'Precision',
                        precisionController,
                        '',
                      ),
                      const SizedBox(height: 16),
                      _buildDialogTextField('Symbol', symbolController, ''),
                      const SizedBox(height: 16),
                      BlocBuilder<InventoryBloc, InventoryState>(
                        builder: (context, state) {
                          final typeList =
                              context
                                  .read<InventoryBloc>()
                                  .unitFormData
                                  ?.types ??
                              [];
                          return _buildDialogDropdownField<String>(
                            'Type',
                            typeList
                                .map(
                                  (t) => DropdownMenuItem<String>(
                                    value: t.value,
                                    child: Text(t.label),
                                  ),
                                )
                                .toList(),
                            selectedType,
                            (val) => setDialogState(() => selectedType = val),
                          );
                        },
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Switch(
                            value: isActive,
                            onChanged: (value) {
                              setDialogState(() => isActive = value);
                            },
                            activeColor: AppColors.redColor,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Is Active',
                            style: GoogleFonts.lato(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 32),
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton(
                          onPressed: () {
                            if (nameController.text.isEmpty) {
                              AppToast.showError(context, 'Name is required');
                              return;
                            }
                            final uniqueId = _getUniqueId();
                            if (uniqueId != null) {
                              context.read<InventoryBloc>().add(
                                AddUnitRequested(
                                  uniqueId: uniqueId,
                                  unit: UnitEntity(
                                    id: 0, // Backend generates ID
                                    name: nameController.text,
                                    shortName: shortNameController.text,
                                    precision: precisionController.text,
                                    symbol: symbolController.text,
                                    type: selectedType ?? '',
                                    isActive: isActive,
                                  ),
                                ),
                              );
                              Navigator.pop(context);
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.redColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Text(
                            'Add Unit',
                            style: GoogleFonts.lato(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _showAddSupplierDialog() {
    final nameController = TextEditingController();
    final emailController = TextEditingController();
    final phoneController = TextEditingController();
    final addressController = TextEditingController();
    int? selectedBranchId;

    _fetchSupplierFormData();

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return Dialog(
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Container(
                width: 500,
                padding: const EdgeInsets.all(32),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Add New Supplier',
                            style: GoogleFonts.lato(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          IconButton(
                            onPressed: () => Navigator.pop(context),
                            icon: const Icon(Icons.close),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      _buildDialogTextField(
                        'Supplier Name',
                        nameController,
                        '',
                      ),
                      const SizedBox(height: 16),
                      _buildDialogTextField(
                        'Email Address',
                        emailController,
                        '',
                      ),
                      const SizedBox(height: 16),
                      _buildDialogTextField(
                        'Phone Number',
                        phoneController,
                        '',
                      ),
                      const SizedBox(height: 16),
                      _buildDialogTextField('Address', addressController, ''),
                      const SizedBox(height: 16),
                      BlocBuilder<InventoryBloc, InventoryState>(
                        builder: (context, state) {
                          final branches =
                              context
                                  .read<InventoryBloc>()
                                  .supplierFormData
                                  ?.branches ??
                              [];
                          return _buildDialogDropdownField<int>(
                            'Select Branch',
                            branches
                                .map(
                                  (b) => DropdownMenuItem<int>(
                                    value: b.id,
                                    child: Text(b.name),
                                  ),
                                )
                                .toList(),
                            selectedBranchId,
                            (val) =>
                                setDialogState(() => selectedBranchId = val),
                          );
                        },
                      ),
                      const SizedBox(height: 32),
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton(
                          onPressed: () {
                            if (nameController.text.isEmpty) {
                              AppToast.showError(context, 'Name is required');
                              return;
                            }
                            final uniqueId = _getUniqueId();
                            if (uniqueId != null) {
                              context.read<InventoryBloc>().add(
                                AddSupplierRequested(
                                  uniqueId: uniqueId,
                                  supplier: SupplierEntity(
                                    id: 0,
                                    name: nameController.text,
                                    email: emailController.text,
                                    phone: phoneController.text,
                                    address: addressController.text,
                                    branchId: selectedBranchId,
                                  ),
                                ),
                              );
                              Navigator.pop(context);
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.redColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Text(
                            'Add Supplier',
                            style: GoogleFonts.lato(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _fetchSupplierFormData() {
    final uniqueId = _getUniqueId();
    if (uniqueId != null) {
      context.read<InventoryBloc>().add(
        GetSupplierFormDataRequested(uniqueId: uniqueId),
      );
    }
  }

  void _fetchIngredientFormData() {
    final uniqueId = _getUniqueId();
    if (uniqueId != null) {
      context.read<InventoryBloc>().add(
        GetIngredientFormDataRequested(uniqueId: uniqueId),
      );
    }
  }

  void _fetchPurchaseFormData() {
    final uniqueId = _getUniqueId();
    if (uniqueId != null) {
      context.read<InventoryBloc>().add(
        GetPurchaseFormDataRequested(uniqueId: uniqueId),
      );
    }
  }

  void _showAddIngredientDialog() {
    final nameController = TextEditingController();
    int? selectedUnitId;
    int? selectedBranchId;
    final priceController = TextEditingController();
    final alertQtyController = TextEditingController();
    bool isActive = true;

    _fetchIngredientFormData();

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return Dialog(
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Container(
                width: 500,
                padding: const EdgeInsets.all(32),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Add New Ingredient',
                            style: GoogleFonts.lato(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          IconButton(
                            onPressed: () => Navigator.pop(context),
                            icon: const Icon(Icons.close),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      _buildDialogTextField(
                        'Ingredient Name',
                        nameController,
                        '',
                      ),
                      const SizedBox(height: 16),
                      BlocBuilder<InventoryBloc, InventoryState>(
                        builder: (context, state) {
                          final units =
                              context
                                  .read<InventoryBloc>()
                                  .ingredientFormData
                                  ?.units ??
                              [];
                          return _buildDialogDropdownField<int>(
                            'Select Unit',
                            units
                                .map(
                                  (u) => DropdownMenuItem<int>(
                                    value: u.id,
                                    child: Text(u.name),
                                  ),
                                )
                                .toList(),
                            selectedUnitId,
                            (val) => setDialogState(() => selectedUnitId = val),
                          );
                        },
                      ),
                      const SizedBox(height: 16),
                      BlocBuilder<InventoryBloc, InventoryState>(
                        builder: (context, state) {
                          final branches =
                              context
                                  .read<InventoryBloc>()
                                  .ingredientFormData
                                  ?.branches ??
                              [];
                          return _buildDialogDropdownField<int>(
                            'Select Branch',
                            branches
                                .map(
                                  (b) => DropdownMenuItem<int>(
                                    value: b.id,
                                    child: Text(b.name),
                                  ),
                                )
                                .toList(),
                            selectedBranchId,
                            (val) =>
                                setDialogState(() => selectedBranchId = val),
                          );
                        },
                      ),
                      const SizedBox(height: 16),
                      _buildDialogTextField(
                        'Purchase Price',
                        priceController,
                        '',
                      ),
                      const SizedBox(height: 16),
                      _buildDialogTextField(
                        'Alert Quantity',
                        alertQtyController,
                        '',
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Switch(
                            value: isActive,
                            onChanged: (value) {
                              setDialogState(() => isActive = value);
                            },
                            activeColor: AppColors.redColor,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Is Active',
                            style: GoogleFonts.lato(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 32),
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton(
                          onPressed: () {
                            if (nameController.text.isEmpty) {
                              AppToast.showError(context, 'Name is required');
                              return;
                            }
                            final uniqueId = _getUniqueId();
                            if (uniqueId != null) {
                              context.read<InventoryBloc>().add(
                                AddIngredientRequested(
                                  uniqueId: uniqueId,
                                  ingredient: IngredientEntity(
                                    id: 0,
                                    name: nameController.text,
                                    unitId: selectedUnitId,
                                    branchId: selectedBranchId,
                                    purchasePrice: num.tryParse(
                                      priceController.text,
                                    ),
                                    alertQuantity: int.tryParse(
                                      alertQtyController.text,
                                    ),
                                    isActive: isActive,
                                    returnable: false, // Default
                                    createdAt: '',
                                    updatedAt: '',
                                    stock: 0,
                                  ),
                                ),
                              );
                              Navigator.pop(context);
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.redColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Text(
                            'Add Ingredient',
                            style: GoogleFonts.lato(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _showEditIngredientDialog(IngredientEntity ingredient) {
    final nameController = TextEditingController(text: ingredient.name);
    int? selectedUnitId = ingredient.unitId;
    int? selectedBranchId = ingredient.branchId;
    final priceController = TextEditingController(
      text: ingredient.purchasePrice?.toString() ?? '',
    );
    final alertQtyController = TextEditingController(
      text: ingredient.alertQuantity?.toString() ?? '',
    );
    bool isActive = ingredient.isActive ?? true;

    _fetchIngredientFormData();

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return Dialog(
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Container(
                width: 500,
                padding: const EdgeInsets.all(32),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Edit Ingredient',
                            style: GoogleFonts.lato(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          IconButton(
                            onPressed: () => Navigator.pop(context),
                            icon: const Icon(Icons.close),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      _buildDialogTextField(
                        'Ingredient Name',
                        nameController,
                        '',
                      ),
                      const SizedBox(height: 16),
                      BlocBuilder<InventoryBloc, InventoryState>(
                        builder: (context, state) {
                          final units =
                              context
                                  .read<InventoryBloc>()
                                  .ingredientFormData
                                  ?.units ??
                              [];
                          return _buildDialogDropdownField<int>(
                            'Select Unit',
                            units
                                .map(
                                  (u) => DropdownMenuItem<int>(
                                    value: u.id,
                                    child: Text(u.name),
                                  ),
                                )
                                .toList(),
                            selectedUnitId,
                            (val) => setDialogState(() => selectedUnitId = val),
                          );
                        },
                      ),
                      const SizedBox(height: 16),
                      BlocBuilder<InventoryBloc, InventoryState>(
                        builder: (context, state) {
                          final branches =
                              context
                                  .read<InventoryBloc>()
                                  .ingredientFormData
                                  ?.branches ??
                              [];
                          return _buildDialogDropdownField<int>(
                            'Select Branch',
                            branches
                                .map(
                                  (b) => DropdownMenuItem<int>(
                                    value: b.id,
                                    child: Text(b.name),
                                  ),
                                )
                                .toList(),
                            selectedBranchId,
                            (val) =>
                                setDialogState(() => selectedBranchId = val),
                          );
                        },
                      ),
                      const SizedBox(height: 16),
                      _buildDialogTextField(
                        'Purchase Price',
                        priceController,
                        '',
                      ),
                      const SizedBox(height: 16),
                      _buildDialogTextField(
                        'Alert Quantity',
                        alertQtyController,
                        '',
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Switch(
                            value: isActive,
                            onChanged: (value) {
                              setDialogState(() => isActive = value);
                            },
                            activeColor: AppColors.redColor,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Is Active',
                            style: GoogleFonts.lato(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 32),
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton(
                          onPressed: () {
                            if (nameController.text.isEmpty) {
                              AppToast.showError(context, 'Name is required');
                              return;
                            }
                            final uniqueId = _getUniqueId();
                            if (uniqueId != null) {
                              context.read<InventoryBloc>().add(
                                UpdateIngredientRequested(
                                  uniqueId: uniqueId,
                                  ingredient: IngredientEntity(
                                    id: ingredient.id,
                                    name: nameController.text,
                                    unitId: selectedUnitId,
                                    branchId: selectedBranchId,
                                    purchasePrice: num.tryParse(
                                      priceController.text,
                                    ),
                                    alertQuantity: int.tryParse(
                                      alertQtyController.text,
                                    ),
                                    isActive: isActive,
                                    returnable: ingredient.returnable,
                                    createdAt: ingredient.createdAt,
                                    updatedAt: ingredient.updatedAt,
                                    stock: ingredient.stock,
                                  ),
                                ),
                              );
                              Navigator.pop(context);
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.redColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Text(
                            'Update Ingredient',
                            style: GoogleFonts.lato(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _showEditUnitDialog(UnitEntity unit) {
    final nameController = TextEditingController(text: unit.name);
    final shortNameController = TextEditingController(text: unit.shortName);
    final precisionController = TextEditingController(text: unit.precision);
    final symbolController = TextEditingController(text: unit.symbol);
    String? selectedType = unit.type;
    bool isActive = unit.isActive;

    _fetchUnitFormData();

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return Dialog(
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Container(
                width: 500,
                padding: const EdgeInsets.all(32),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Edit Unit',
                            style: GoogleFonts.lato(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          IconButton(
                            onPressed: () => Navigator.pop(context),
                            icon: const Icon(Icons.close),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      _buildDialogTextField('Name', nameController, ''),
                      const SizedBox(height: 16),
                      _buildDialogTextField(
                        'Short Name',
                        shortNameController,
                        '',
                      ),
                      const SizedBox(height: 16),
                      _buildDialogTextField(
                        'Precision',
                        precisionController,
                        '',
                      ),
                      const SizedBox(height: 16),
                      _buildDialogTextField('Symbol', symbolController, ''),
                      const SizedBox(height: 16),
                      BlocBuilder<InventoryBloc, InventoryState>(
                        builder: (context, state) {
                          final typeList =
                              context
                                  .read<InventoryBloc>()
                                  .unitFormData
                                  ?.types ??
                              [];
                          return _buildDialogDropdownField<String>(
                            'Type',
                            typeList
                                .map(
                                  (t) => DropdownMenuItem<String>(
                                    value: t.value,
                                    child: Text(t.label),
                                  ),
                                )
                                .toList(),
                            selectedType,
                            (val) => setDialogState(() => selectedType = val),
                          );
                        },
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Switch(
                            value: isActive,
                            onChanged: (value) {
                              setDialogState(() => isActive = value);
                            },
                            activeColor: AppColors.redColor,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Is Active',
                            style: GoogleFonts.lato(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 32),
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton(
                          onPressed: () {
                            if (nameController.text.isEmpty) {
                              AppToast.showError(context, 'Name is required');
                              return;
                            }
                            final uniqueId = _getUniqueId();
                            if (uniqueId != null) {
                              context.read<InventoryBloc>().add(
                                UpdateUnitRequested(
                                  uniqueId: uniqueId,
                                  unit: UnitEntity(
                                    id: unit.id,
                                    name: nameController.text,
                                    shortName: shortNameController.text,
                                    precision: precisionController.text,
                                    symbol: symbolController.text,
                                    type: selectedType ?? '',
                                    isActive: isActive,
                                  ),
                                ),
                              );
                              Navigator.pop(context);
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.redColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Text(
                            'Update Unit',
                            style: GoogleFonts.lato(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _showEditSupplierDialog(SupplierEntity supplier) {
    final nameController = TextEditingController(text: supplier.name);
    final emailController = TextEditingController(text: supplier.email);
    final phoneController = TextEditingController(text: supplier.phone);
    final addressController = TextEditingController(text: supplier.address);
    int? selectedBranchId = supplier.branchId;

    _fetchSupplierFormData();

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return Dialog(
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Container(
                width: 500,
                padding: const EdgeInsets.all(32),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Edit Supplier',
                            style: GoogleFonts.lato(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          IconButton(
                            onPressed: () => Navigator.pop(context),
                            icon: const Icon(Icons.close),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      _buildDialogTextField(
                        'Supplier Name',
                        nameController,
                        '',
                      ),
                      const SizedBox(height: 16),
                      _buildDialogTextField(
                        'Email Address',
                        emailController,
                        '',
                      ),
                      const SizedBox(height: 16),
                      _buildDialogTextField(
                        'Phone Number',
                        phoneController,
                        '',
                      ),
                      const SizedBox(height: 16),
                      _buildDialogTextField('Address', addressController, ''),
                      const SizedBox(height: 16),
                      BlocBuilder<InventoryBloc, InventoryState>(
                        builder: (context, state) {
                          final branches =
                              context
                                  .read<InventoryBloc>()
                                  .supplierFormData
                                  ?.branches ??
                              [];
                          return _buildDialogDropdownField<int>(
                            'Select Branch',
                            branches
                                .map(
                                  (b) => DropdownMenuItem<int>(
                                    value: b.id,
                                    child: Text(b.name),
                                  ),
                                )
                                .toList(),
                            selectedBranchId,
                            (val) =>
                                setDialogState(() => selectedBranchId = val),
                          );
                        },
                      ),
                      const SizedBox(height: 32),
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton(
                          onPressed: () {
                            if (nameController.text.isEmpty) {
                              AppToast.showError(context, 'Name is required');
                              return;
                            }
                            final uniqueId = _getUniqueId();
                            if (uniqueId != null) {
                              context.read<InventoryBloc>().add(
                                UpdateSupplierRequested(
                                  uniqueId: uniqueId,
                                  supplier: SupplierEntity(
                                    id: supplier.id,
                                    name: nameController.text,
                                    email: emailController.text,
                                    phone: phoneController.text,
                                    address: addressController.text,
                                    branchId: selectedBranchId,
                                  ),
                                ),
                              );
                              Navigator.pop(context);
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.redColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Text(
                            'Update Supplier',
                            style: GoogleFonts.lato(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _showAddPurchaseDialog() {
    int? selectedSupplierId;
    int? selectedIngredientId;
    int? selectedBranchId;
    final dateController = TextEditingController(
      text: DateFormat('yyyy-MM-dd').format(DateTime.now()),
    );
    final refNoController = TextEditingController();
    final statusController = TextEditingController(text: 'received');
    final kitchenIdController = TextEditingController(text: '1');
    final taxAmountController = TextEditingController(text: '0');
    final discountAmountController = TextEditingController(text: '0');
    final shippingChargesController = TextEditingController(text: '0');
    final otherChargesController = TextEditingController(text: '0');
    final noteController = TextEditingController();

    _fetchPurchaseFormData();

    // Basic item controllers for one item
    final itemQuantityController = TextEditingController();
    final itemUnitPriceController = TextEditingController();
    final itemTaxAmountController = TextEditingController(text: '0');
    final itemDiscountAmountController = TextEditingController(text: '0');

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return Dialog(
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Container(
                width: 700,
                padding: const EdgeInsets.all(32),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Add New Purchase',
                            style: GoogleFonts.lato(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          IconButton(
                            onPressed: () => Navigator.pop(context),
                            icon: const Icon(Icons.close),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      Row(
                        children: [
                          Expanded(
                            child: BlocBuilder<InventoryBloc, InventoryState>(
                              builder: (context, state) {
                                final branches =
                                    context
                                        .read<InventoryBloc>()
                                        .purchaseFormData
                                        ?.branches ??
                                    [];
                                return _buildDialogDropdownField<int>(
                                  'Select Branch',
                                  branches
                                      .map(
                                        (b) => DropdownMenuItem<int>(
                                          value: b.id,
                                          child: Text(b.name),
                                        ),
                                      )
                                      .toList(),
                                  selectedBranchId,
                                  (val) => setDialogState(
                                    () => selectedBranchId = val,
                                  ),
                                );
                              },
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: BlocBuilder<InventoryBloc, InventoryState>(
                              builder: (context, state) {
                                final supplierList =
                                    context
                                        .read<InventoryBloc>()
                                        .purchaseFormData
                                        ?.suppliers ??
                                    [];
                                return _buildDialogDropdownField<int>(
                                  'Select Supplier',
                                  supplierList
                                      .map(
                                        (s) => DropdownMenuItem<int>(
                                          value: s.id,
                                          child: Text(s.name),
                                        ),
                                      )
                                      .toList(),
                                  selectedSupplierId,
                                  (val) => setDialogState(
                                    () => selectedSupplierId = val,
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: _buildDialogTextField(
                              'Date (yyyy-mm-dd)',
                              dateController,
                              '',
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildDialogTextField(
                              'Reference No',
                              refNoController,
                              '',
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: _buildDialogTextField(
                              'Status',
                              statusController,
                              '',
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildDialogTextField(
                              'Kitchen ID',
                              kitchenIdController,
                              '',
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: _buildDialogTextField(
                              'Shipping Charges',
                              shippingChargesController,
                              '',
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildDialogTextField(
                              'Tax Amount',
                              taxAmountController,
                              '',
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: _buildDialogTextField(
                              'Discount Amount',
                              discountAmountController,
                              '',
                            ),
                          ),
                          const SizedBox(width: 16),
                          const Spacer(),
                        ],
                      ),
                      const SizedBox(height: 16),
                      _buildDialogTextField('Note', noteController, ''),
                      const SizedBox(height: 24),
                      Text(
                        'Purchase Item',
                        style: GoogleFonts.lato(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Divider(),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: BlocBuilder<InventoryBloc, InventoryState>(
                              builder: (context, state) {
                                final ingredientList =
                                    context
                                        .read<InventoryBloc>()
                                        .purchaseFormData
                                        ?.ingredients ??
                                    [];
                                return _buildDialogDropdownField<int>(
                                  'Select Ingredient',
                                  ingredientList
                                      .map(
                                        (i) => DropdownMenuItem<int>(
                                          value: i.id,
                                          child: Text(i.name),
                                        ),
                                      )
                                      .toList(),
                                  selectedIngredientId,
                                  (val) => setDialogState(
                                    () => selectedIngredientId = val,
                                  ),
                                );
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _buildDialogTextField(
                              'Quantity',
                              itemQuantityController,
                              '',
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _buildDialogTextField(
                              'Unit Price',
                              itemUnitPriceController,
                              '',
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 32),
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton(
                          onPressed: () {
                            if (selectedSupplierId == null ||
                                refNoController.text.isEmpty) {
                              AppToast.showError(
                                context,
                                'Supplier and Reference No are required',
                              );
                              return;
                            }
                            final uniqueId = _getUniqueId();
                            if (uniqueId != null) {
                              final items = <PurchaseItemEntity>[];
                              if (selectedIngredientId != null) {
                                items.add(
                                  PurchaseItemEntity(
                                    ingredientId: selectedIngredientId!,
                                    quantity:
                                        num.tryParse(
                                          itemQuantityController.text,
                                        ) ??
                                        0,
                                    unitCost:
                                        num.tryParse(
                                          itemUnitPriceController.text,
                                        ) ??
                                        0,
                                    taxAmount:
                                        num.tryParse(
                                          itemTaxAmountController.text,
                                        ) ??
                                        0,
                                    discountAmount:
                                        num.tryParse(
                                          itemDiscountAmountController.text,
                                        ) ??
                                        0,
                                  ),
                                );
                              }

                              context.read<InventoryBloc>().add(
                                AddPurchaseRequested(
                                  uniqueId: uniqueId,
                                  purchase: PurchaseEntity(
                                    id: 0,
                                    branchId: selectedBranchId ?? 1,
                                    supplierId: selectedSupplierId ?? 0,
                                    currencyId: 1, // Default
                                    tax: taxAmountController.text,
                                    discount: discountAmountController.text,
                                    status: statusController.text,
                                    referenceNo: refNoController.text,
                                    total: '0', // Calculated on backend usually
                                    createdAt: '',
                                    updatedAt: '',
                                    date: dateController.text,
                                    kitchenId:
                                        int.tryParse(
                                          kitchenIdController.text,
                                        ) ??
                                        1,
                                    taxAmount:
                                        num.tryParse(
                                          taxAmountController.text,
                                        ) ??
                                        0,
                                    discountAmount:
                                        num.tryParse(
                                          discountAmountController.text,
                                        ) ??
                                        0,
                                    shippingCharges:
                                        num.tryParse(
                                          shippingChargesController.text,
                                        ) ??
                                        0,
                                    otherCharges:
                                        num.tryParse(
                                          otherChargesController.text,
                                        ) ??
                                        0,
                                    notes: noteController.text,
                                    items: items,
                                  ),
                                ),
                              );
                              Navigator.pop(context);
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.redColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Text(
                            'Add Purchase',
                            style: GoogleFonts.lato(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _showEditPurchaseDialog(PurchaseEntity purchase) {
    int? selectedSupplierId = purchase.supplierId;
    int? selectedIngredientId = purchase.items?.isNotEmpty == true
        ? purchase.items![0].ingredientId
        : null;
    int? selectedBranchId = purchase.branchId;

    final dateController = TextEditingController(text: purchase.date);
    final refNoController = TextEditingController(text: purchase.referenceNo);
    final statusController = TextEditingController(text: purchase.status);
    final kitchenIdController = TextEditingController(
      text: purchase.kitchenId?.toString() ?? '1',
    );
    final taxAmountController = TextEditingController(
      text: purchase.taxAmount?.toString() ?? '0',
    );
    final discountAmountController = TextEditingController(
      text: purchase.discountAmount?.toString() ?? '0',
    );
    final shippingChargesController = TextEditingController(
      text: purchase.shippingCharges?.toString() ?? '0',
    );
    final otherChargesController = TextEditingController(
      text: purchase.otherCharges?.toString() ?? '0',
    );
    final noteController = TextEditingController(text: purchase.notes ?? '');

    // Item controllers (assuming single item for simplicity as per user request example)
    final existingItem = purchase.items?.isNotEmpty == true
        ? purchase.items![0]
        : null;
    final itemQuantityController = TextEditingController(
      text: existingItem?.quantity.toString() ?? '',
    );
    final itemUnitPriceController = TextEditingController(
      text: existingItem?.unitCost.toString() ?? '',
    );
    final itemTaxAmountController = TextEditingController(
      text: existingItem?.taxAmount.toString() ?? '0',
    );
    final itemDiscountAmountController = TextEditingController(
      text: existingItem?.discountAmount.toString() ?? '0',
    );

    _fetchPurchaseFormData();

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return Dialog(
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Container(
                width: 700,
                padding: const EdgeInsets.all(32),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Edit Purchase',
                            style: GoogleFonts.lato(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          IconButton(
                            onPressed: () => Navigator.pop(context),
                            icon: const Icon(Icons.close),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      Row(
                        children: [
                          Expanded(
                            child: BlocBuilder<InventoryBloc, InventoryState>(
                              builder: (context, state) {
                                final branches =
                                    context
                                        .read<InventoryBloc>()
                                        .purchaseFormData
                                        ?.branches ??
                                    [];
                                return _buildDialogDropdownField<int>(
                                  'Select Branch',
                                  branches
                                      .map(
                                        (b) => DropdownMenuItem<int>(
                                          value: b.id,
                                          child: Text(b.name),
                                        ),
                                      )
                                      .toList(),
                                  selectedBranchId,
                                  (val) => setDialogState(
                                    () => selectedBranchId = val,
                                  ),
                                );
                              },
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: BlocBuilder<InventoryBloc, InventoryState>(
                              builder: (context, state) {
                                final supplierList =
                                    context
                                        .read<InventoryBloc>()
                                        .purchaseFormData
                                        ?.suppliers ??
                                    [];
                                return _buildDialogDropdownField<int>(
                                  'Select Supplier',
                                  supplierList
                                      .map(
                                        (s) => DropdownMenuItem<int>(
                                          value: s.id,
                                          child: Text(s.name),
                                        ),
                                      )
                                      .toList(),
                                  selectedSupplierId,
                                  (val) => setDialogState(
                                    () => selectedSupplierId = val,
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: _buildDialogTextField(
                              'Date (yyyy-mm-dd)',
                              dateController,
                              '',
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildDialogTextField(
                              'Reference No',
                              refNoController,
                              '',
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: _buildDialogTextField(
                              'Status',
                              statusController,
                              '',
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildDialogTextField(
                              'Kitchen ID',
                              kitchenIdController,
                              '',
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: _buildDialogTextField(
                              'Shipping Charges',
                              shippingChargesController,
                              '',
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildDialogTextField(
                              'Tax Amount',
                              taxAmountController,
                              '',
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: _buildDialogTextField(
                              'Discount Amount',
                              discountAmountController,
                              '',
                            ),
                          ),
                          const SizedBox(width: 16),
                          const Spacer(),
                        ],
                      ),
                      const SizedBox(height: 16),
                      _buildDialogTextField('Note', noteController, ''),
                      const SizedBox(height: 24),
                      Text(
                        'Purchase Item',
                        style: GoogleFonts.lato(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Divider(),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: BlocBuilder<InventoryBloc, InventoryState>(
                              builder: (context, state) {
                                final ingredientList =
                                    context
                                        .read<InventoryBloc>()
                                        .purchaseFormData
                                        ?.ingredients ??
                                    [];
                                return _buildDialogDropdownField<int>(
                                  'Select Ingredient',
                                  ingredientList
                                      .map(
                                        (i) => DropdownMenuItem<int>(
                                          value: i.id,
                                          child: Text(i.name),
                                        ),
                                      )
                                      .toList(),
                                  selectedIngredientId,
                                  (val) => setDialogState(
                                    () => selectedIngredientId = val,
                                  ),
                                );
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _buildDialogTextField(
                              'Quantity',
                              itemQuantityController,
                              '',
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _buildDialogTextField(
                              'Unit Price',
                              itemUnitPriceController,
                              '',
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 32),
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton(
                          onPressed: () {
                            if (selectedSupplierId == null ||
                                refNoController.text.isEmpty) {
                              AppToast.showError(
                                context,
                                'Supplier and Reference No are required',
                              );
                              return;
                            }
                            final uniqueId = _getUniqueId();
                            if (uniqueId != null) {
                              final items = <PurchaseItemEntity>[];
                              if (selectedIngredientId != null) {
                                items.add(
                                  PurchaseItemEntity(
                                    ingredientId: selectedIngredientId!,
                                    quantity:
                                        num.tryParse(
                                          itemQuantityController.text,
                                        ) ??
                                        0,
                                    unitCost:
                                        num.tryParse(
                                          itemUnitPriceController.text,
                                        ) ??
                                        0,
                                    taxAmount:
                                        num.tryParse(
                                          itemTaxAmountController.text,
                                        ) ??
                                        0,
                                    discountAmount:
                                        num.tryParse(
                                          itemDiscountAmountController.text,
                                        ) ??
                                        0,
                                  ),
                                );
                              }

                              context.read<InventoryBloc>().add(
                                UpdatePurchaseRequested(
                                  uniqueId: uniqueId,
                                  purchase: PurchaseEntity(
                                    id: purchase.id,
                                    branchId:
                                        selectedBranchId ?? purchase.branchId,
                                    supplierId:
                                        selectedSupplierId ??
                                        purchase.supplierId,
                                    currencyId: purchase.currencyId,
                                    tax: taxAmountController.text,
                                    discount: discountAmountController.text,
                                    status: statusController.text,
                                    referenceNo: refNoController.text,
                                    total: purchase.total,
                                    createdAt: purchase.createdAt,
                                    updatedAt: purchase.updatedAt,
                                    date: dateController.text,
                                    kitchenId:
                                        int.tryParse(
                                          kitchenIdController.text,
                                        ) ??
                                        1,
                                    taxAmount:
                                        num.tryParse(
                                          taxAmountController.text,
                                        ) ??
                                        0,
                                    discountAmount:
                                        num.tryParse(
                                          discountAmountController.text,
                                        ) ??
                                        0,
                                    shippingCharges:
                                        num.tryParse(
                                          shippingChargesController.text,
                                        ) ??
                                        0,
                                    otherCharges:
                                        num.tryParse(
                                          otherChargesController.text,
                                        ) ??
                                        0,
                                    notes: noteController.text,
                                    items: items,
                                  ),
                                ),
                              );
                              Navigator.pop(context);
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.redColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Text(
                            'Update Purchase',
                            style: GoogleFonts.lato(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildDialogDropdownField<T>(
    String label,
    List<DropdownMenuItem<T>> items,
    T? value,
    void Function(T?) onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.lato(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<T>(
          value: value,
          items: items,
          onChanged: onChanged,
          icon: const Icon(Icons.keyboard_arrow_down, color: Colors.grey),
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Color(0xFFD9D9D9)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Color(0xFFD9D9D9)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: AppColors.redColor),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
          ),
          dropdownColor: Colors.white,
          style: GoogleFonts.lato(color: Colors.black, fontSize: 14),
        ),
      ],
    );
  }

  Widget _buildDialogTextField(
    String label,
    TextEditingController controller,
    String hint,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.lato(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: GoogleFonts.lato(color: Colors.grey, fontSize: 14),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Color(0xFFD9D9D9)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Color(0xFFD9D9D9)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: AppColors.redColor),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRowText(String text) {
    return Text(
      text,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: GoogleFonts.lato(color: const Color(0xFF8C8C8C), fontSize: 14),
    );
  }
}
