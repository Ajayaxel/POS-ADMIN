import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pos/features/branches/domain/entities/branch_entity.dart';
import 'package:pos/features/branches/domain/usecases/branch_params.dart';
import 'package:pos/features/branches/presentation/bloc/branches_bloc.dart';
import 'package:pos/features/branches/presentation/bloc/branches_event.dart';
import 'package:pos/features/branches/presentation/bloc/branches_state.dart';
import 'package:pos/themes/appcolors.dart';

class CreateBranchStepper extends StatefulWidget {
  final String uniqueId;
  final BranchEntity? branch;
  final VoidCallback onBack;

  const CreateBranchStepper({
    super.key,
    required this.uniqueId,
    this.branch,
    required this.onBack,
  });

  @override
  State<CreateBranchStepper> createState() => _CreateBranchStepperState();
}

class _CreateBranchStepperState extends State<CreateBranchStepper> {
  int _currentStep = 1;
  final int _totalSteps = 3;

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _regNumberController = TextEditingController();
  final _cashThresholdController = TextEditingController();

  bool _isActive = true;
  int? _selectedCountryId;
  int? _selectedCurrencyId;
  int? _selectedTimeZoneId;

  final List<String> _selectedOrderTypes = [];
  final List<String> _selectedPaymentMethods = [];

  TimeOfDay _openingTime = const TimeOfDay(hour: 8, minute: 0);
  TimeOfDay _closingTime = const TimeOfDay(hour: 23, minute: 0);

  @override
  void initState() {
    super.initState();
    context.read<BranchesBloc>().add(
      GetBranchFormDataRequested(widget.uniqueId),
    );

    if (widget.branch != null) {
      _nameController.text = widget.branch!.name;
      _emailController.text = widget.branch!.email ?? '';
      _phoneController.text = widget.branch!.phone ?? '';
      _addressController.text = widget.branch!.address ?? '';
      _regNumberController.text = widget.branch!.registrationNumber ?? '';
      _cashThresholdController.text =
          widget.branch!.cashDifferenceThreshold ?? '10';
      _isActive = widget.branch!.isActive;
      _selectedCountryId = widget.branch!.countryId;
      _selectedCurrencyId = widget.branch!.currencyId;
      _selectedTimeZoneId = widget.branch!.timeZoneId;
      _selectedOrderTypes.addAll(widget.branch!.orderType ?? []);
      _selectedPaymentMethods.addAll(widget.branch!.paymentMethod ?? []);

      if (widget.branch!.openingTime != null) {
        final parts = widget.branch!.openingTime!.split(':');
        _openingTime = TimeOfDay(
          hour: int.parse(parts[0]),
          minute: int.parse(parts[1]),
        );
      }
      if (widget.branch!.closingTime != null) {
        final parts = widget.branch!.closingTime!.split(':');
        _closingTime = TimeOfDay(
          hour: int.parse(parts[0]),
          minute: int.parse(parts[1]),
        );
      }
    } else {
      _cashThresholdController.text = '10';
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _regNumberController.dispose();
    _cashThresholdController.dispose();
    super.dispose();
  }

  void _nextStep() {
    if (_currentStep == 1 && !_validateStep1()) return;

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

  void _submit() {
    final params = BranchParams(
      id: widget.branch?.id,
      name: _nameController.text,
      email: _emailController.text,
      phone: _phoneController.text,
      address: _addressController.text,
      countryId: _selectedCountryId ?? 1,
      registrationNumber: _regNumberController.text,
      currencyId: _selectedCurrencyId ?? 1,
      timeZoneId: _selectedTimeZoneId ?? 1,
      orderType: _selectedOrderTypes,
      cashDifferenceThreshold:
          double.tryParse(_cashThresholdController.text) ?? 10.0,
      paymentMethod: _selectedPaymentMethods,
      isActive: _isActive,
      openingTime:
          '${_openingTime.hour.toString().padLeft(2, '0')}:${_openingTime.minute.toString().padLeft(2, '0')}',
      closingTime:
          '${_closingTime.hour.toString().padLeft(2, '0')}:${_closingTime.minute.toString().padLeft(2, '0')}',
    );

    if (widget.branch == null) {
      context.read<BranchesBloc>().add(
        CreateBranchRequested(uniqueId: widget.uniqueId, params: params),
      );
    } else {
      context.read<BranchesBloc>().add(
        UpdateBranchRequested(
          uniqueId: widget.uniqueId,
          branchId: widget.branch!.id,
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
          'Branch Information',
          style: GoogleFonts.lato(fontSize: 28, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 48),
        _buildInputField('Branch Name', 'Enter branch name', _nameController),
        const SizedBox(height: 24),
        _buildInputField('Email', 'branch@example.com', _emailController),
        const SizedBox(height: 24),
        _buildInputField('Phone', '1234567890', _phoneController),
        const SizedBox(height: 24),
        _buildInputField('Address', 'Enter branch address', _addressController),
        const SizedBox(height: 32),
        Row(
          children: [
            Text(
              'Active Status',
              style: GoogleFonts.lato(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Spacer(),
            Switch(
              value: _isActive,
              onChanged: (v) => setState(() => _isActive = v),
              activeColor: AppColors.redColor,
            ),
          ],
        ),
      ],
    );
  }

  bool _validateStep1() {
    if (_nameController.text.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please enter branch name')));
      return false;
    }
    return true;
  }

  Widget _buildStep2() {
    return BlocBuilder<BranchesBloc, BranchesState>(
      builder: (context, state) {
        final formData = state is BranchesLoaded ? state.formData : null;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Regional Settings',
              style: GoogleFonts.lato(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 48),
            _buildCountryDropdown(formData?.countries ?? []),
            const SizedBox(height: 24),
            _buildInputField(
              'Registration Number',
              'REG123456',
              _regNumberController,
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: _buildCurrencyDropdown(formData?.currencies ?? []),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildTimeZoneDropdown(formData?.timeZones ?? []),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: _buildTimePicker(
                    'Opening Time',
                    _openingTime,
                    (t) => setState(() => _openingTime = t!),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildTimePicker(
                    'Closing Time',
                    _closingTime,
                    (t) => setState(() => _closingTime = t!),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  Widget _buildStep3() {
    return BlocBuilder<BranchesBloc, BranchesState>(
      builder: (context, state) {
        final formData = state is BranchesLoaded ? state.formData : null;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'POS Settings',
              style: GoogleFonts.lato(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 48),
            _buildMultiSelectField(
              'Order Types',
              formData?.orderTypes.map((e) => e.value).toList() ?? [],
              formData?.orderTypes.map((e) => e.name).toList() ?? [],
              _selectedOrderTypes,
            ),
            const SizedBox(height: 24),
            _buildInputField(
              'Cash Difference Threshold',
              '10',
              _cashThresholdController,
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 24),
            _buildMultiSelectField(
              'Payment Methods',
              formData?.paymentMethods.map((e) => e.value).toList() ?? [],
              formData?.paymentMethods.map((e) => e.name).toList() ?? [],
              _selectedPaymentMethods,
            ),
          ],
        );
      },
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

  Widget _buildCountryDropdown(List<dynamic> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Country',
          style: GoogleFonts.lato(fontSize: 16, fontWeight: FontWeight.bold),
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
              value: _selectedCountryId,
              hint: const Text('Select Country'),
              items: items.isEmpty
                  ? [
                      const DropdownMenuItem<int>(
                        value: 0,
                        child: Text('Loading countries...'),
                      ),
                    ]
                  : items
                        .map(
                          (e) => DropdownMenuItem<int>(
                            value: e.id,
                            child: Text(e.name),
                          ),
                        )
                        .toList(),
              onChanged: items.isEmpty
                  ? null
                  : (v) => setState(() => _selectedCountryId = v),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCurrencyDropdown(List<dynamic> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Currency',
          style: GoogleFonts.lato(fontSize: 16, fontWeight: FontWeight.bold),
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
              value: _selectedCurrencyId,
              hint: const Text('Select Currency'),
              items: items.isEmpty
                  ? [
                      const DropdownMenuItem<int>(
                        value: 0,
                        child: Text('Loading...'),
                      ),
                    ]
                  : items
                        .map(
                          (e) => DropdownMenuItem<int>(
                            value: e.id,
                            child: Text(e.currency),
                          ),
                        )
                        .toList(),
              onChanged: items.isEmpty
                  ? null
                  : (v) => setState(() => _selectedCurrencyId = v),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTimeZoneDropdown(List<dynamic> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Time Zone',
          style: GoogleFonts.lato(fontSize: 16, fontWeight: FontWeight.bold),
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
              value: _selectedTimeZoneId,
              hint: const Text('Select Zone'),
              items: items.isEmpty
                  ? [
                      const DropdownMenuItem<int>(
                        value: 0,
                        child: Text('Loading...'),
                      ),
                    ]
                  : items
                        .map(
                          (e) => DropdownMenuItem<int>(
                            value: e.id,
                            child: Text(
                              e.label,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        )
                        .toList(),
              onChanged: items.isEmpty
                  ? null
                  : (v) => setState(() => _selectedTimeZoneId = v),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTimePicker(
    String label,
    TimeOfDay current,
    Function(TimeOfDay?) onSelected,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.lato(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        InkWell(
          onTap: () async {
            final picked = await showTimePicker(
              context: context,
              initialTime: current,
            );
            onSelected(picked);
          },
          child: Container(
            height: 56,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              color: const Color(0xFFF7F8FA),
              borderRadius: BorderRadius.circular(16),
            ),
            alignment: Alignment.centerLeft,
            child: Text(
              current.format(context),
              style: GoogleFonts.lato(fontSize: 16),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMultiSelectField(
    String label,
    List<String> values,
    List<String> names,
    List<String> selectedList,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.lato(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: List.generate(values.length, (index) {
            final val = values[index];
            final name = names[index];
            final isSelected = selectedList.contains(val);
            return FilterChip(
              label: Text(name),
              selected: isSelected,
              onSelected: (selected) {
                setState(() {
                  if (selected) {
                    selectedList.add(val);
                  } else {
                    selectedList.remove(val);
                  }
                });
              },
              selectedColor: AppColors.redColor.withOpacity(0.2),
              checkmarkColor: AppColors.redColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            );
          }),
        ),
      ],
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
                ? (widget.branch == null ? 'Create Branch' : 'Update Branch')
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
