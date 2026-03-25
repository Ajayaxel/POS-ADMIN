import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pos/features/menus/domain/entities/menu_option_entity.dart';
import 'package:pos/features/menus/domain/usecases/option_params.dart';
import 'package:pos/features/menus/presentation/bloc/menus_bloc.dart';
import 'package:pos/features/menus/presentation/bloc/menus_event.dart';
import 'package:pos/features/menus/presentation/bloc/menus_state.dart';
import 'package:pos/themes/appcolors.dart';

class CreateOptionStepper extends StatefulWidget {
  final String uniqueId;
  final MenuOptionEntity? option;
  final VoidCallback onBack;

  const CreateOptionStepper({
    super.key,
    required this.uniqueId,
    this.option,
    required this.onBack,
  });

  @override
  State<CreateOptionStepper> createState() => _CreateOptionStepperState();
}

class _CreateOptionStepperState extends State<CreateOptionStepper> {
  int _currentStep = 1;
  final int _totalSteps = 3;

  final _nameController = TextEditingController();
  int? _selectedBranchId;
  String? _selectedType;
  bool _isRequired = false;

  final List<OptionValueParams> _values = [];

  // Controllers for adding new value
  final _valueLabelController = TextEditingController();
  final _valuePriceController = TextEditingController();
  String? _selectedValuePriceType = 'Fixed';

  @override
  void initState() {
    super.initState();
    context.read<MenusBloc>().add(FetchOptionFormData(widget.uniqueId));

    if (widget.option != null) {
      _nameController.text = widget.option!.name;
      _selectedBranchId = widget.option!.branchId;
      _selectedType = widget.option!.type;
      _isRequired = widget.option!.required;

      _values.addAll(
        widget.option!.values.map(
          (v) => OptionValueParams(
            label: v.label,
            price: double.tryParse(v.price) ?? 0.0,
            priceType: v.priceType,
            currencyId: v.currencyId,
          ),
        ),
      );
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _valueLabelController.dispose();
    _valuePriceController.dispose();
    super.dispose();
  }

  void _nextStep() {
    if (_currentStep < _totalSteps) {
      setState(() => _currentStep++);
    } else {
      _submit();
    }
  }

  void _previousStep() {
    if (_currentStep > 1) {
      setState(() => _currentStep--);
    } else {
      widget.onBack();
    }
  }

  void _addValue() {
    if (_valueLabelController.text.isNotEmpty &&
        _valuePriceController.text.isNotEmpty &&
        _selectedValuePriceType != null) {
      setState(() {
        _values.add(
          OptionValueParams(
            label: _valueLabelController.text,
            price: double.tryParse(_valuePriceController.text) ?? 0.0,
            priceType: _selectedValuePriceType!,
            currencyId: 1, // Default currency
          ),
        );
        _valueLabelController.clear();
        _valuePriceController.clear();
      });
    }
  }

  void _removeValue(int index) {
    setState(() => _values.removeAt(index));
  }

  void _submit() {
    final params = OptionParams(
      id: widget.option?.id,
      name: _nameController.text,
      branchId: _selectedBranchId ?? 0,
      type: _selectedType ?? '',
      required: _isRequired,
      values: _values,
    );

    if (widget.option == null) {
      context.read<MenusBloc>().add(
        CreateOptionEvent(uniqueId: widget.uniqueId, params: params),
      );
    } else {
      context.read<MenusBloc>().add(
        UpdateOptionEvent(
          uniqueId: widget.uniqueId,
          optionId: widget.option!.id,
          params: params,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              TextButton.icon(
                onPressed: _previousStep,
                icon: const Icon(
                  Icons.arrow_back_ios,
                  size: 16,
                  color: Colors.black87,
                ),
                label: Text(
                  'Back',
                  style: GoogleFonts.lato(
                    color: Colors.black87,
                    fontWeight: FontWeight.w600,
                    fontSize: 18,
                  ),
                ),
              ),
              Expanded(child: Center(child: _buildStepperIndicator())),
              const Opacity(
                opacity: 0,
                child: Text('Back', style: TextStyle(fontSize: 18)),
              ),
            ],
          ),
          const SizedBox(height: 60),
          Expanded(
            child: SingleChildScrollView(
              child: Center(
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 600),
                  child: _buildCurrentStep(),
                ),
              ),
            ),
          ),
          const SizedBox(height: 40),
          Center(
            child: Container(
              constraints: const BoxConstraints(maxWidth: 600),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [_buildNextButton()],
              ),
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildStepperIndicator() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(_totalSteps, (index) {
        int step = index + 1;
        bool isCompleted = _currentStep > step;
        bool isActive = _currentStep == step;

        return Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isActive || isCompleted
                    ? AppColors.redColor
                    : const Color(0xFFE0E0E0),
              ),
              child: Center(
                child: isCompleted
                    ? const Icon(Icons.check, color: Colors.white, size: 20)
                    : Text(
                        '$step',
                        style: GoogleFonts.lato(
                          color: isActive
                              ? Colors.white
                              : const Color(0xFF828282),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
            ),
            if (index < _totalSteps - 1)
              Container(
                width: 60,
                height: 2,
                color: isCompleted
                    ? AppColors.redColor
                    : const Color(0xFFE0E0E0),
              ),
          ],
        );
      }),
    );
  }

  Widget _buildCurrentStep() {
    switch (_currentStep) {
      case 1:
        return _buildStep1();
      case 2:
        return _buildStep2();
      case 3:
        return _buildStep3();
      default:
        return _buildStep1();
    }
  }

  Widget _buildStep1() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Option Details',
          style: GoogleFonts.lato(fontSize: 28, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 48),
        _buildInputField('Option Name', 'e.g. Add Cheese', _nameController),
        const SizedBox(height: 24),
        _buildBranchDropdown(),
        const SizedBox(height: 24),
        _buildTypeDropdown(),
        const SizedBox(height: 32),
        Row(
          children: [
            Text(
              'Required Option',
              style: GoogleFonts.lato(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Spacer(),
            Switch(
              value: _isRequired,
              onChanged: (v) => setState(() => _isRequired = v),
              activeColor: AppColors.redColor,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStep2() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Option Values',
          style: GoogleFonts.lato(fontSize: 28, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(
          'Add labels and prices for this option.',
          style: GoogleFonts.lato(fontSize: 16, color: Colors.grey),
        ),
        const SizedBox(height: 48),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xFFF7F8FA),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey.withOpacity(0.1)),
          ),
          child: Column(
            children: [
              _buildInputField(
                'Value Label',
                'e.g. Cheddar',
                _valueLabelController,
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _buildInputField(
                      'Price',
                      '0.00',
                      _valuePriceController,
                      keyboardType: TextInputType.number,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(child: _buildPriceTypeDropdown()),
                ],
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _addValue,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.redColor,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    'Add Value',
                    style: GoogleFonts.lato(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 32),
        Text(
          'Added Values',
          style: GoogleFonts.lato(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        if (_values.isEmpty)
          Center(
            child: Text(
              'No values added yet',
              style: GoogleFonts.lato(color: Colors.grey),
            ),
          )
        else
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _values.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final val = _values[index];
              return Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.withOpacity(0.2)),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            val.label,
                            style: GoogleFonts.lato(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            '${val.price} (${val.priceType})',
                            style: GoogleFonts.lato(
                              color: Colors.grey,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete_outline, color: Colors.red),
                      onPressed: () => _removeValue(index),
                    ),
                  ],
                ),
              );
            },
          ),
      ],
    );
  }

  Widget _buildStep3() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Summary & Review',
          style: GoogleFonts.lato(fontSize: 28, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 48),
        _buildReviewRow('Option Name', _nameController.text),
        _buildReviewRow('Type', _selectedType ?? 'Not selected'),
        _buildReviewRow('Required', _isRequired ? 'Yes' : 'No'),
        _buildReviewRow('Values Count', _values.length.toString()),
        const SizedBox(height: 24),
        Text(
          'Values List:',
          style: GoogleFonts.lato(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        ..._values
            .map(
              (v) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(
                  '• ${v.label}: ${v.price} (${v.priceType})',
                  style: GoogleFonts.lato(fontSize: 14),
                ),
              ),
            )
            .toList(),
      ],
    );
  }

  Widget _buildInputField(
    String label,
    String hint,
    TextEditingController controller, {
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.lato(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: const Color(0xFFF7F8FA),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBranchDropdown() {
    return BlocBuilder<MenusBloc, MenusState>(
      builder: (context, state) {
        List<dynamic> branches = [];
        if (state is MenusLoaded && state.optionFormData != null) {
          branches = state.optionFormData!.branches;
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Branch',
              style: GoogleFonts.lato(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: const Color(0xFFF7F8FA),
                borderRadius: BorderRadius.circular(16),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<int>(
                  isExpanded: true,
                  value: _selectedBranchId,
                  items: branches
                      .map(
                        (b) => DropdownMenuItem<int>(
                          value: b.id,
                          child: Text(b.name),
                        ),
                      )
                      .toList(),
                  onChanged: (v) => setState(() => _selectedBranchId = v),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildTypeDropdown() {
    return BlocBuilder<MenusBloc, MenusState>(
      builder: (context, state) {
        List<dynamic> types = [];
        if (state is MenusLoaded && state.optionFormData != null) {
          types = state.optionFormData!.types;
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Type',
              style: GoogleFonts.lato(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: const Color(0xFFF7F8FA),
                borderRadius: BorderRadius.circular(16),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  isExpanded: true,
                  value: _selectedType,
                  items: types
                      .map(
                        (t) => DropdownMenuItem<String>(
                          value: t.value,
                          child: Text(t.label),
                        ),
                      )
                      .toList(),
                  onChanged: (v) => setState(() => _selectedType = v),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildPriceTypeDropdown() {
    return BlocBuilder<MenusBloc, MenusState>(
      builder: (context, state) {
        List<String> priceTypes = ['Fixed', 'Percentage'];
        if (state is MenusLoaded && state.optionFormData != null) {
          priceTypes = state.optionFormData!.priceTypes;
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Price Type',
              style: GoogleFonts.lato(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: const Color(0xFFF7F8FA),
                borderRadius: BorderRadius.circular(16),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  isExpanded: true,
                  value: _selectedValuePriceType,
                  items: priceTypes
                      .map(
                        (pt) => DropdownMenuItem<String>(
                          value: pt,
                          child: Text(pt),
                        ),
                      )
                      .toList(),
                  onChanged: (v) => setState(() => _selectedValuePriceType = v),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildReviewRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Text(
            label,
            style: GoogleFonts.lato(fontSize: 16, color: Colors.grey),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: GoogleFonts.lato(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNextButton() {
    return ElevatedButton(
      onPressed: _nextStep,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.redColor,
        padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 18),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            _currentStep == _totalSteps
                ? (widget.option == null ? 'Create Option' : 'Update Option')
                : 'Next',
            style: GoogleFonts.lato(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(width: 12),
          Icon(
            _currentStep == _totalSteps ? Icons.check : Icons.arrow_forward,
            color: Colors.white,
            size: 20,
          ),
        ],
      ),
    );
  }
}
