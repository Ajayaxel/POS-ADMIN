import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pos/core/utils/widgets/app_loader.dart';
import 'package:pos/core/utils/widgets/delete_dialog.dart';
import 'package:pos/core/utils/widgets/app_toast.dart';
import 'package:pos/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:pos/features/auth/presentation/bloc/auth_state.dart';
import 'package:pos/features/discounts/domain/entities/discount_entity.dart';
import 'package:pos/features/discounts/presentation/bloc/discounts_bloc.dart';
import 'package:pos/features/discounts/presentation/bloc/discounts_event.dart';
import 'package:pos/features/discounts/presentation/bloc/discounts_state.dart';
import 'package:pos/features/discounts/domain/entities/discount_form_data_entity.dart';
import 'package:pos/themes/appcolors.dart';
import 'package:intl/intl.dart';

class DiscountsScreen extends StatefulWidget {
  const DiscountsScreen({super.key});

  @override
  State<DiscountsScreen> createState() => _DiscountsScreenState();
}

class _DiscountsScreenState extends State<DiscountsScreen> {
  bool _isCreating = false;
  int _currentStep = 1;
  DiscountEntity? _editingDiscount;
  DiscountFormDataEntity? _formData;

  // Form Controllers
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _noteController = TextEditingController();
  final TextEditingController _valueController = TextEditingController();
  final TextEditingController _maxDiscountController = TextEditingController();
  final TextEditingController _minSpendController = TextEditingController();
  final TextEditingController _maxSpendController = TextEditingController();
  final TextEditingController _usageLimitController = TextEditingController();
  final TextEditingController _perCustomerLimitController =
      TextEditingController();

  String _discountTypeValue = 'percentage';
  String _discountTypeLabel = 'Percentage';
  bool _isActive = true;

  // Selected Options
  List<int> _selectedBranchIds = [];
  List<String> _selectedOrderTypes = [];
  List<String> _selectedAvailableDays = [];
  List<int> _selectedCategoryIds = [];
  List<int> _selectedProductIds = [];
  String _typeValue = 'bill_wise';
  String _typeLabel = 'Bill Wise';
  DateTime? _startDate;
  DateTime? _endDate;

  @override
  void initState() {
    super.initState();
    _fetchDiscounts();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _noteController.dispose();
    _valueController.dispose();
    _maxDiscountController.dispose();
    _minSpendController.dispose();
    _maxSpendController.dispose();
    _usageLimitController.dispose();
    _perCustomerLimitController.dispose();
    super.dispose();
  }

  void _fetchDiscounts() {
    final uniqueId = _getUniqueId();
    if (uniqueId != null) {
      context.read<DiscountsBloc>().add(GetDiscountsRequested(uniqueId));
    }
  }

  void _fetchFormData() {
    if (_formData != null) return; // Avoid duplicate API calling
    final uniqueId = _getUniqueId();
    if (uniqueId != null) {
      context.read<DiscountsBloc>().add(GetDiscountFormDataRequested(uniqueId));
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

  void _startEditing(DiscountEntity discount) {
    _fetchFormData();
    setState(() {
      _isCreating = true;
      _editingDiscount = discount;
      _currentStep = 1;

      // Pre-fill controllers
      _titleController.text = discount.title;
      _noteController.text = discount.note ?? '';
      _valueController.text = discount.value;
      _maxDiscountController.text = discount.maxDiscount ?? '';
      _minSpendController.text = discount.minSpend ?? '';
      _maxSpendController.text = discount.maxSpend ?? '';
      _usageLimitController.text = discount.usageLimit?.toString() ?? '';
      _perCustomerLimitController.text =
          discount.perCustomerLimit?.toString() ?? '';
      _discountTypeLabel = discount.discountType;
      _discountTypeValue = discount.discountType.toLowerCase();
      _isActive = discount.isActive;

      _selectedBranchIds = List<int>.from(discount.branchId);
      _selectedOrderTypes = List<String>.from(discount.orderType ?? []);
      _selectedAvailableDays = List<String>.from(discount.availableDay ?? []);
      _selectedCategoryIds = List<int>.from(discount.categoryId ?? []);
      _selectedProductIds = List<int>.from(discount.productId ?? []);
      _typeValue = discount.type ?? 'bill_wise';
      _typeLabel = _typeValue == 'bill_wise' ? 'Bill Wise' : 'Product Wise';
      _startDate = discount.startDate != null
          ? DateTime.parse(discount.startDate!)
          : null;
      _endDate = discount.endDate != null
          ? DateTime.parse(discount.endDate!)
          : null;
    });
  }

  void _resetForm() {
    setState(() {
      _isCreating = false;
      _editingDiscount = null;
      _currentStep = 1;
      _titleController.clear();
      _noteController.clear();
      _valueController.clear();
      _maxDiscountController.clear();
      _minSpendController.clear();
      _maxSpendController.clear();
      _usageLimitController.clear();
      _perCustomerLimitController.clear();
      _discountTypeLabel = 'Percentage';
      _discountTypeValue = 'percentage';
      _isActive = true;

      _selectedBranchIds = [];
      _selectedOrderTypes = [];
      _selectedAvailableDays = [];
      _selectedCategoryIds = [];
      _selectedProductIds = [];
      _typeValue = 'bill_wise';
      _typeLabel = 'Bill Wise';
      _startDate = null;
      _endDate = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<DiscountsBloc, DiscountsState>(
      listener: (context, state) {
        if (state is FormDataLoaded) {
          setState(() => _formData = state.formData);
        } else if (state is DiscountCreated) {
          AppToast.showSuccess(context, 'Discount created successfully');
          _resetForm();
        } else if (state is DiscountUpdated) {
          AppToast.showSuccess(context, 'Discount updated successfully');
          _resetForm();
        } else if (state is DiscountDeleted) {
          AppToast.showSuccess(context, 'Discount deleted successfully');
        } else if (state is DiscountsError) {
          AppToast.showError(context, state.message);
        }
      },
      child: LayoutBuilder(
        builder: (context, constraints) {
          bool isMobile = constraints.maxWidth < 768;

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildTopBar(isMobile),
                const SizedBox(height: 24),
                if (!_isCreating) ...[
                  _buildCreateButton(),
                  const SizedBox(height: 24),
                  Expanded(
                    child: BlocBuilder<DiscountsBloc, DiscountsState>(
                      builder: (context, state) {
                        if (state is DiscountsLoading) {
                          return const Center(child: AppLoader());
                        } else if (state is DiscountsError) {
                          return Center(child: Text(state.message));
                        } else if (state is DiscountsLoaded) {
                          if (state.discounts.isEmpty) {
                            return const Center(
                              child: Text('No discounts found'),
                            );
                          }
                          return _buildDiscountsTable(
                            constraints.maxWidth,
                            state.discounts,
                          );
                        }
                        return const SizedBox.shrink();
                      },
                    ),
                  ),
                ] else ...[
                  _buildStepper(),
                  const SizedBox(height: 40),
                  Expanded(child: _buildCreateDiscountWizard()),
                ],
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildTopBar(bool isMobile) {
    return Row(
      children: [
        Text(
          'Discount',
          style: GoogleFonts.lato(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        const Spacer(),
        _buildSearchBar(isMobile),
        const SizedBox(width: 12),
        _buildFilterButton(),
      ],
    );
  }

  Widget _buildSearchBar(bool isMobile) {
    return Container(
      width: isMobile ? 150 : 260,
      height: 42,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F6FA),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        children: [
          const Icon(Icons.search, color: Colors.black54, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search',
                hintStyle: GoogleFonts.lato(
                  color: Colors.grey[400],
                  fontSize: 14,
                ),
                border: InputBorder.none,
                isDense: true,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterButton() {
    return Container(
      height: 42,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F6FA),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        children: [
          Text(
            'Filter: All',
            style: GoogleFonts.lato(
              color: Colors.black,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(width: 8),
          const Icon(
            Icons.keyboard_arrow_down,
            color: Colors.black54,
            size: 18,
          ),
        ],
      ),
    );
  }

  Widget _buildCreateButton() {
    return Align(
      alignment: Alignment.centerRight,
      child: SizedBox(
        height: 42,
        child: ElevatedButton(
          onPressed: () {
            _resetForm();
            _fetchFormData();
            setState(() {
              _isCreating = true;
              _currentStep = 1;
            });
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.redColor,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6),
            ),
            elevation: 0,
          ),
          child: Text(
            '+ Create Discount',
            style: GoogleFonts.lato(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStepper() {
    return Center(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildStepCircle(1),
          _buildStepLine(1),
          _buildStepCircle(2),
          _buildStepLine(2),
          _buildStepCircle(3),
        ],
      ),
    );
  }

  Widget _buildStepCircle(int step) {
    bool isCompletedOrActive = _currentStep >= step;
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: isCompletedOrActive
            ? AppColors.redColor
            : const Color(0xFFA8A8A8),
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: Text(
        step.toString(),
        style: GoogleFonts.lato(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
    );
  }

  Widget _buildStepLine(int afterStep) {
    bool isCompleted = _currentStep > afterStep;
    return Container(
      width: 40,
      height: 1,
      color: isCompleted ? AppColors.redColor : const Color(0xFFA8A8A8),
    );
  }

  Widget _buildCreateDiscountWizard() {
    switch (_currentStep) {
      case 1:
        return _buildStep1();
      case 2:
        return _buildStep2();
      case 3:
        return _buildStep3();
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildStep1() {
    return Center(
      child: SizedBox(
        width: 600,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Discount Information',
              style: GoogleFonts.lato(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 32),
            _buildTextField('Title', controller: _titleController),
            const SizedBox(height: 16),
            _buildDropdownField(
              'Branch',
              value: _selectedBranchIds.isEmpty
                  ? null
                  : _formData?.branches
                            .where((b) => _selectedBranchIds.contains(b.id))
                            .map((b) => b.name)
                            .join(', ') ??
                        'Selected ${_selectedBranchIds.length}',
              onTap: _showBranchSelector,
            ),
            const SizedBox(height: 16),
            _buildTextField(
              'Note',
              isMultiLine: true,
              controller: _noteController,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Checkbox(
                  value: _isActive,
                  onChanged: (val) {
                    setState(() => _isActive = val ?? true);
                  },
                  visualDensity: VisualDensity.compact,
                ),
                Text(
                  'Active',
                  style: GoogleFonts.lato(color: Colors.grey[600]),
                ),
              ],
            ),
            const SizedBox(height: 32),
            Align(
              alignment: Alignment.centerRight,
              child: _buildWizardButton('Next', () {
                setState(() => _currentStep = 2);
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStep2() {
    return Center(
      child: SizedBox(
        width: 600,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Details',
                style: GoogleFonts.lato(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: _buildDropdownField(
                      'Scope',
                      value: _typeLabel,
                      onTap: _showScopeSelector,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Spacer(), // Balance the row
                  const SizedBox(width: 12),
                  const Spacer(),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _buildDropdownField(
                      'Type',
                      value: _discountTypeLabel,
                      onTap: _showTypeSelector,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildTextField(
                      'Value',
                      controller: _valueController,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildTextField(
                      'Max Discount',
                      controller: _maxDiscountController,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                      'Min Spend',
                      controller: _minSpendController,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildTextField(
                      'Max Spend',
                      controller: _maxSpendController,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              Text(
                'Availability',
                style: GoogleFonts.lato(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: _buildDateField(
                      'Start date',
                      value: _startDate,
                      onTap: () => _selectDate(true),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildDateField(
                      'End date',
                      value: _endDate,
                      onTap: () => _selectDate(false),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              Text(
                'Limits',
                style: GoogleFonts.lato(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                      'Usage limit',
                      controller: _usageLimitController,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildTextField(
                      'Per customer limit',
                      controller: _perCustomerLimitController,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 48),
              Align(
                alignment: Alignment.centerRight,
                child: _buildWizardButton('Next', () {
                  setState(() => _currentStep = 3);
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStep3() {
    return Center(
      child: SizedBox(
        width: 600,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Conditions',
              style: GoogleFonts.lato(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 32),
            Row(
              children: [
                Expanded(
                  child: _buildDropdownField(
                    'Order Type',
                    value: _selectedOrderTypes.isEmpty
                        ? null
                        : _formData?.orderTypes
                              .where(
                                (t) => _selectedOrderTypes.contains(t.value),
                              )
                              .map((t) => t.name)
                              .join(', '),
                    onTap: _showOrderTypeSelector,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildDropdownField(
                    'Available Days',
                    value: _selectedAvailableDays.isEmpty
                        ? null
                        : _formData?.availableDays
                              .where(
                                (d) => _selectedAvailableDays.contains(d.value),
                              )
                              .map((d) => d.name)
                              .join(', '),
                    onTap: _showDaysSelector,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _buildDropdownField(
                    'Categories',
                    value: _selectedCategoryIds.isEmpty
                        ? null
                        : _formData?.categories
                                  .where(
                                    (c) => _selectedCategoryIds.contains(c.id),
                                  )
                                  .map((c) => c.name)
                                  .join(', ') ??
                              'Selected ${_selectedCategoryIds.length}',
                    onTap: _showCategorySelector,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildDropdownField(
                    'Products',
                    value: _selectedProductIds.isEmpty
                        ? null
                        : _formData?.products
                                  .where(
                                    (p) => _selectedProductIds.contains(p.id),
                                  )
                                  .map((p) => p.name)
                                  .join(', ') ??
                              'Selected ${_selectedProductIds.length}',
                    onTap: _showProductSelector,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 48),
            Align(
              alignment: Alignment.centerRight,
              child: _buildWizardButton(
                _editingDiscount == null ? 'Save' : 'Update',
                () {
                  _handleSubmit();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _handleSubmit() {
    final uniqueId = _getUniqueId();
    if (uniqueId == null) return;

    final body = {
      'title': _titleController.text,
      'branch_id': _selectedBranchIds,
      'note': _noteController.text,
      'is_active': _isActive,
      'discount_type': _discountTypeValue,
      'value': double.tryParse(_valueController.text) ?? 0,
      'max_discount': double.tryParse(_maxDiscountController.text),
      'min_spend': double.tryParse(_minSpendController.text),
      'max_spend': double.tryParse(_maxSpendController.text),
      'start_date': _startDate != null
          ? DateFormat('yyyy-MM-dd').format(_startDate!)
          : null,
      'end_date': _endDate != null
          ? DateFormat('yyyy-MM-dd').format(_endDate!)
          : null,
      'usage_limit': int.tryParse(_usageLimitController.text),
      'per_customer_limit': int.tryParse(_perCustomerLimitController.text),
      'order_type': _selectedOrderTypes,
      'available_day': _selectedAvailableDays,
      'category_id': _selectedCategoryIds,
      'product_id': _selectedProductIds,
      'type': _typeValue,
    };

    if (_editingDiscount == null) {
      context.read<DiscountsBloc>().add(
        CreateDiscountRequested(uniqueId: uniqueId, body: body),
      );
    } else {
      context.read<DiscountsBloc>().add(
        UpdateDiscountRequested(
          uniqueId: uniqueId,
          discountId: _editingDiscount!.id,
          body: body,
        ),
      );
    }
  }

  Widget _buildTextField(
    String hint, {
    bool isMultiLine = false,
    TextEditingController? controller,
  }) {
    return Container(
      height: isMultiLine ? 100 : 48,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F6FA),
        borderRadius: BorderRadius.circular(6),
      ),
      child: TextField(
        controller: controller,
        maxLines: isMultiLine ? 4 : 1,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: GoogleFonts.lato(color: Colors.grey[400], fontSize: 15),
          border: InputBorder.none,
          contentPadding: isMultiLine
              ? const EdgeInsets.symmetric(vertical: 12)
              : null,
        ),
      ),
    );
  }

  Widget _buildDropdownField(
    String hint, {
    String? value,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 48,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: const Color(0xFFF5F6FA),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                value ?? hint,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.lato(
                  color: value == null ? Colors.grey[400] : Colors.black,
                  fontSize: 15,
                ),
              ),
            ),
            const Icon(Icons.keyboard_arrow_down, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  Widget _buildDateField(String hint, {DateTime? value, VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 48,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: const Color(0xFFF5F6FA),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Row(
          children: [
            const Icon(
              Icons.calendar_today_outlined,
              color: Colors.grey,
              size: 20,
            ),
            const SizedBox(width: 12),
            Text(
              value != null ? DateFormat('yyyy-MM-dd').format(value) : hint,
              style: GoogleFonts.lato(
                color: value == null ? Colors.grey[400] : Colors.black,
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showBranchSelector() {
    if (_formData == null) return;
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Select Branches'),
              content: SizedBox(
                width: 300,
                child: ListView(
                  shrinkWrap: true,
                  children: _formData!.branches.map((branch) {
                    return CheckboxListTile(
                      title: Text(branch.name),
                      value: _selectedBranchIds.contains(branch.id),
                      onChanged: (val) {
                        setDialogState(() {
                          if (val == true) {
                            _selectedBranchIds.add(branch.id);
                          } else {
                            _selectedBranchIds.remove(branch.id);
                          }
                        });
                        setState(() {});
                      },
                    );
                  }).toList(),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Done'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showTypeSelector() {
    if (_formData == null) return;
    showDialog(
      context: context,
      builder: (context) {
        return SimpleDialog(
          title: const Text('Select Discount Type'),
          children: _formData!.types.map((type) {
            return SimpleDialogOption(
              onPressed: () {
                setState(() {
                  _discountTypeLabel = type.label;
                  _discountTypeValue = type.value;
                });
                Navigator.pop(context);
              },
              child: Text(type.label),
            );
          }).toList(),
        );
      },
    );
  }

  void _showScopeSelector() {
    if (_formData == null) return;
    showDialog(
      context: context,
      builder: (context) {
        return SimpleDialog(
          title: const Text('Select Scope'),
          children: _formData!.scopes.map((scope) {
            return SimpleDialogOption(
              onPressed: () {
                setState(() {
                  _typeLabel = scope.label;
                  _typeValue = scope.value;
                });
                Navigator.pop(context);
              },
              child: Text(scope.label),
            );
          }).toList(),
        );
      },
    );
  }

  void _selectDate(bool isStart) async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (date != null) {
      setState(() {
        if (isStart) {
          _startDate = date;
        } else {
          _endDate = date;
        }
      });
    }
  }

  void _showOrderTypeSelector() {
    if (_formData == null) return;
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Select Order Types'),
              content: SizedBox(
                width: 300,
                child: ListView(
                  shrinkWrap: true,
                  children: _formData!.orderTypes.map((type) {
                    return CheckboxListTile(
                      title: Text(type.name),
                      value: _selectedOrderTypes.contains(type.value),
                      onChanged: (val) {
                        setDialogState(() {
                          if (val == true) {
                            _selectedOrderTypes.add(type.value);
                          } else {
                            _selectedOrderTypes.remove(type.value);
                          }
                        });
                        setState(() {});
                      },
                    );
                  }).toList(),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Done'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showDaysSelector() {
    if (_formData == null) return;
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Select Days'),
              content: SizedBox(
                width: 300,
                child: ListView(
                  shrinkWrap: true,
                  children: _formData!.availableDays.map((day) {
                    return CheckboxListTile(
                      title: Text(day.name),
                      value: _selectedAvailableDays.contains(day.value),
                      onChanged: (val) {
                        setDialogState(() {
                          if (val == true) {
                            _selectedAvailableDays.add(day.value);
                          } else {
                            _selectedAvailableDays.remove(day.value);
                          }
                        });
                        setState(() {});
                      },
                    );
                  }).toList(),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Done'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showCategorySelector() {
    if (_formData == null) return;
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Select Categories'),
              content: SizedBox(
                width: 300,
                child: ListView(
                  shrinkWrap: true,
                  children: _formData!.categories.map((cat) {
                    return CheckboxListTile(
                      title: Text(cat.name),
                      value: _selectedCategoryIds.contains(cat.id),
                      onChanged: (val) {
                        setDialogState(() {
                          if (val == true) {
                            _selectedCategoryIds.add(cat.id);
                          } else {
                            _selectedCategoryIds.remove(cat.id);
                          }
                        });
                        setState(() {});
                      },
                    );
                  }).toList(),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Done'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showProductSelector() {
    if (_formData == null) return;
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Select Products'),
              content: SizedBox(
                width: 300,
                child: ListView(
                  shrinkWrap: true,
                  children: _formData!.products.map((p) {
                    return CheckboxListTile(
                      title: Text(p.name),
                      value: _selectedProductIds.contains(p.id),
                      onChanged: (val) {
                        setDialogState(() {
                          if (val == true) {
                            _selectedProductIds.add(p.id);
                          } else {
                            _selectedProductIds.remove(p.id);
                          }
                        });
                        setState(() {});
                      },
                    );
                  }).toList(),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Done'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Widget _buildWizardButton(String label, VoidCallback onTap) {
    return SizedBox(
      width: 120,
      height: 42,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.redColor,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        ),
        child: Text(
          label,
          style: GoogleFonts.lato(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
    );
  }

  Widget _buildDiscountsTable(
    double screenWidth,
    List<DiscountEntity> discounts,
  ) {
    final columns = [
      'Title',
      'Branch',
      'Type',
      'Value',
      'Used',
      'Status',
      'Created At',
      'Action',
    ];

    return Column(
      children: [
        // Table Header
        Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          decoration: const BoxDecoration(color: Color(0xFFF5F6FA)),
          child: Row(
            children: columns.map((col) {
              return Expanded(
                flex: _getColumnFlex(col),
                child: Text(
                  col,
                  style: GoogleFonts.lato(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              );
            }).toList(),
          ),
        ),
        // Table Rows
        Expanded(
          child: ListView.builder(
            itemCount: discounts.length,
            itemBuilder: (context, index) {
              return _buildTableRow(discounts[index]);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildTableRow(DiscountEntity discount) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFF5F6FA), width: 1)),
      ),
      child: Row(
        children: [
          Expanded(
            flex: _getColumnFlex('Title'),
            child: Text(
              discount.title,
              style: GoogleFonts.lato(fontSize: 14, color: Colors.grey[600]),
            ),
          ),
          Expanded(
            flex: _getColumnFlex('Branch'),
            child: Text(
              discount.branchId.isEmpty ? 'All' : discount.branchId.join(', '),
              style: GoogleFonts.lato(fontSize: 14, color: Colors.grey[600]),
            ),
          ),
          Expanded(
            flex: _getColumnFlex('Type'),
            child: _buildTypeBadge(discount.discountType),
          ),
          Expanded(
            flex: _getColumnFlex('Value'),
            child: Text(
              discount.discountType == 'percentage'
                  ? '${discount.value}%'
                  : discount.value,
              style: GoogleFonts.lato(fontSize: 14, color: Colors.grey[600]),
            ),
          ),
          Expanded(
            flex: _getColumnFlex('Used'),
            child: Text(
              discount.timesUsed.toString(),
              style: GoogleFonts.lato(fontSize: 14, color: Colors.grey[600]),
            ),
          ),
          Expanded(
            flex: _getColumnFlex('Status'),
            child: _buildStatusBadge(discount.isActive ? 'Active' : 'Inactive'),
          ),
          Expanded(
            flex: _getColumnFlex('Created At'),
            child: Text(
              DateFormat('yyyy-MM-dd hh:mm a').format(discount.createdAt),
              style: GoogleFonts.lato(fontSize: 14, color: Colors.grey[600]),
            ),
          ),
          Expanded(
            flex: _getColumnFlex('Action'),
            child: Row(
              children: [
                InkWell(
                  onTap: () => _startEditing(discount),
                  child: Icon(
                    Icons.edit_square,
                    color: Colors.blue[600],
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                InkWell(
                  onTap: () => DeleteDialog.show(
                    context,
                    title: 'Delete Discount',
                    content:
                        'Are you sure you want to delete "${discount.title}"? This action cannot be undone.',
                    onConfirm: () {
                      final uniqueId = _getUniqueId();
                      if (uniqueId != null) {
                        context.read<DiscountsBloc>().add(
                          DeleteDiscountRequested(uniqueId, discount.id),
                        );
                      }
                    },
                  ),
                  child: Icon(
                    Icons.delete,
                    color: AppColors.redColor,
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

  Widget _buildTypeBadge(String type) {
    bool isPercent = type.toLowerCase() == 'percentage';
    return UnconstrainedBox(
      alignment: Alignment.centerLeft,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: isPercent ? const Color(0xFFE6F7FF) : const Color(0xFFFFF7E6),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Text(
          isPercent ? 'Percent' : 'Fixed',
          style: GoogleFonts.lato(
            color: isPercent
                ? const Color(0xFF1890FF)
                : const Color(0xFFFA8C16),
            fontSize: 13,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildStatusBadge(String status) {
    bool isActive = status == 'Active';
    return UnconstrainedBox(
      alignment: Alignment.centerLeft,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isActive ? const Color(0xFFD1FAE5) : const Color(0xFFFEE2E2),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Text(
          status,
          style: GoogleFonts.lato(
            color: isActive ? const Color(0xFF059669) : const Color(0xFFDC2626),
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  int _getColumnFlex(String columnName) {
    switch (columnName) {
      case 'Title':
        return 3;
      case 'Branch':
        return 2;
      case 'Type':
        return 2;
      case 'Value':
        return 2;
      case 'Used':
        return 1;
      case 'Status':
        return 2;
      case 'Created At':
        return 4;
      case 'Action':
        return 2;
      default:
        return 2;
    }
  }
}
