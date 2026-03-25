import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pos/core/utils/widgets/app_loader.dart';
import 'package:pos/features/menus/domain/entities/menu_entity.dart';
import 'package:pos/features/menus/domain/usecases/menu_params.dart';
import 'package:pos/features/menus/presentation/bloc/menus_bloc.dart';
import 'package:pos/features/menus/presentation/bloc/menus_event.dart';
import 'package:pos/features/menus/presentation/bloc/menus_state.dart';
import 'package:pos/themes/appcolors.dart';

class CreateMenuStepper extends StatefulWidget {
  final String uniqueId;
  final MenuEntity? menu; // For edit mode
  final VoidCallback onBack;

  const CreateMenuStepper({
    super.key,
    required this.uniqueId,
    required this.onBack,
    this.menu,
  });

  // Removed static show method as we'll use it as a widget

  @override
  State<CreateMenuStepper> createState() => _CreateMenuStepperState();
}

class _CreateMenuStepperState extends State<CreateMenuStepper> {
  int _currentStep = 1;
  final int _totalSteps = 4;

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _itemSearchController = TextEditingController();
  final TextEditingController _branchSearchController = TextEditingController();
  final TextEditingController _startTimeController = TextEditingController(
    text: '00:00',
  );
  final TextEditingController _endTimeController = TextEditingController(
    text: '23:59',
  );

  List<dynamic> _selectedItems = [];
  List<dynamic> _selectedBranches = [];
  bool _isOnlineVisibility = true;
  bool _isMenuStatus = true;
  bool _isAllDay = true;

  @override
  void initState() {
    super.initState();
    if (widget.menu != null) {
      _nameController.text = widget.menu!.name;
      _isOnlineVisibility = widget.menu!.isOnlineVisibility;
      _isMenuStatus = widget.menu!.isMenuStatus;
      _isAllDay = widget.menu!.isAllDay;
      if (!_isAllDay) {
        _startTimeController.text = widget.menu!.startingTime ?? '00:00';
        _endTimeController.text = widget.menu!.endingTime ?? '23:59';
      }
      // Note: We might need to load existing items/branches if editing
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _itemSearchController.dispose();
    _branchSearchController.dispose();
    _startTimeController.dispose();
    _endTimeController.dispose();
    super.dispose();
  }

  bool _validateCurrentStep() {
    String? errorMessage;

    switch (_currentStep) {
      case 1:
        if (_nameController.text.trim().isEmpty) {
          errorMessage = 'Please enter a menu name';
        }
        break;
      case 2:
        if (_selectedItems.isEmpty) {
          errorMessage = 'Please select at least one menu item';
        }
        break;
      case 3:
        if (_selectedBranches.isEmpty) {
          errorMessage = 'Please select at least one branch';
        }
        break;
    }

    if (errorMessage != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(errorMessage),
          backgroundColor: Colors.redAccent,
          behavior: SnackBarBehavior.floating,
          margin: const EdgeInsets.all(20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      );
      return false;
    }
    return true;
  }

  void _nextStep() {
    if (!_validateCurrentStep()) return;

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
    final params = MenuParams(
      id: widget.menu?.id,
      name: _nameController.text,
      isOnlineVisibility: _isOnlineVisibility,
      isMenuStatus: _isMenuStatus,
      isAllDay: _isAllDay,
      startingTime: _isAllDay ? '00:00' : _startTimeController.text,
      endingTime: _isAllDay ? '23:59' : _endTimeController.text,
      menuItemIds: _selectedItems.map((e) => (e['id'] as num).toInt()).toList(),
      branchIds: _selectedBranches
          .map((e) => (e['id'] as num).toInt())
          .toList(),
    );

    if (widget.menu == null) {
      context.read<MenusBloc>().add(
        CreateMenuEvent(uniqueId: widget.uniqueId, params: params),
      );
    } else {
      context.read<MenusBloc>().add(
        UpdateMenuEvent(uniqueId: widget.uniqueId, params: params),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<MenusBloc, MenusState>(
      listener: (context, state) {
        if (state is MenusActionSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Colors.green,
            ),
          );
          widget.onBack();
          context.read<MenusBloc>().add(FetchMenus(widget.uniqueId));
        } else if (state is MenusError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message), backgroundColor: Colors.red),
          );
        }
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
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
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 0),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
              ),
              Expanded(child: Center(child: _buildStepper())),
              // Dummy placeholder to keep the stepper perfectly centered
              const Opacity(
                opacity: 0,
                child: Padding(
                  padding: EdgeInsets.only(left: 32),
                  child: Text('Back', style: TextStyle(fontSize: 18)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 60),
          Expanded(
            child: SingleChildScrollView(
              child: Center(
                child: Container(
                  width: 700,
                  padding: const EdgeInsets.symmetric(horizontal: 40),
                  child: _buildCurrentStep(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepper() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(_totalSteps, (index) {
        int stepNum = index + 1;
        bool isCompleted = stepNum < _currentStep;
        bool isActive = stepNum == _currentStep;

        return Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isActive
                    ? AppColors.redColor
                    : (isCompleted
                          ? AppColors.redColor
                          : const Color(0xFFE0E0E0)),
                boxShadow: isActive
                    ? [
                        BoxShadow(
                          color: AppColors.redColor.withOpacity(0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ]
                    : [],
              ),
              child: Center(
                child: Text(
                  '$stepNum',
                  style: GoogleFonts.lato(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
            if (index < _totalSteps - 1)
              Container(
                width: 48,
                height: 2,
                margin: const EdgeInsets.symmetric(horizontal: 4),
                color: stepNum < _currentStep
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
      case 4:
        return _buildStep4();
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildStep1() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Start by naming your menu',
          style: GoogleFonts.lato(
            fontSize: 28,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF1A1A1A),
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Give your menu a name so you can easily find and manage it later.',
          style: GoogleFonts.lato(
            fontSize: 17,
            color: const Color(0xFF666666),
            height: 1.5,
          ),
        ),
        const SizedBox(height: 32),
        TextField(
          controller: _nameController,
          style: GoogleFonts.lato(fontSize: 18, fontWeight: FontWeight.w500),
          decoration: InputDecoration(
            hintText: 'Lunch Menu, Food Truck Menu, Valentine\'s Brunch',
            hintStyle: GoogleFonts.lato(color: Colors.black26, fontSize: 17),
            filled: true,
            fillColor: const Color(0xFFF7F8FA),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: Colors.grey[200]!, width: 1),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: AppColors.redColor, width: 2),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 20,
            ),
          ),
        ),
        const SizedBox(height: 40),
        Align(alignment: Alignment.centerRight, child: _buildNextButton()),
      ],
    );
  }

  Widget _buildStep2() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Add items to your menu',
          style: GoogleFonts.lato(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Select existing items or create new ones to build your menu.',
          style: GoogleFonts.lato(fontSize: 16, color: Colors.black54),
        ),
        const SizedBox(height: 32),
        _buildSearchField(
          controller: _itemSearchController,
          hintText: 'Search Food here',
          onChanged: (query) {
            if (query.length >= 2) {
              context.read<MenusBloc>().add(
                SearchItems(uniqueId: widget.uniqueId, query: query),
              );
            }
          },
        ),
        const SizedBox(height: 20),
        BlocBuilder<MenusBloc, MenusState>(
          builder: (context, state) {
            if (state is MenusLoaded &&
                state.searchedItems != null &&
                _itemSearchController.text.isNotEmpty) {
              return Container(
                constraints: const BoxConstraints(maxHeight: 200),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey[200]!),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: state.searchedItems!.length,
                  itemBuilder: (context, index) {
                    final item = state.searchedItems![index];
                    return ListTile(
                      title: Text(item['name']),
                      onTap: () {
                        setState(() {
                          if (!_selectedItems.any(
                            (e) => e['id'] == item['id'],
                          )) {
                            _selectedItems.add(item);
                          }
                          _itemSearchController.clear();
                        });
                      },
                    );
                  },
                ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
        const SizedBox(height: 20),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: _selectedItems.map((item) {
            return _buildChip(item['name'], () {
              setState(
                () => _selectedItems.removeWhere((e) => e['id'] == item['id']),
              );
            });
          }).toList(),
        ),
        const SizedBox(height: 32),
        _buildSecondaryButton('+Add New Item', () {
          // Add new item logic
        }),
        const SizedBox(height: 40),
        Align(alignment: Alignment.centerRight, child: _buildNextButton()),
      ],
    );
  }

  Widget _buildStep3() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Where do you want this menu to be available?',
          style: GoogleFonts.lato(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'If your business has multiple branches, you can choose which locations will use this menu.',
          style: GoogleFonts.lato(fontSize: 16, color: Colors.black54),
        ),
        const SizedBox(height: 32),
        _buildSearchField(
          controller: _branchSearchController,
          hintText: 'Select one or more branches',
          onChanged: (query) {
            if (query.length >= 2) {
              context.read<MenusBloc>().add(
                SearchBranches(uniqueId: widget.uniqueId, query: query),
              );
            }
          },
        ),
        const SizedBox(height: 20),
        BlocBuilder<MenusBloc, MenusState>(
          builder: (context, state) {
            if (state is MenusLoaded &&
                state.searchedBranches != null &&
                _branchSearchController.text.isNotEmpty) {
              return Container(
                constraints: const BoxConstraints(maxHeight: 200),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey[200]!),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: state.searchedBranches!.length,
                  itemBuilder: (context, index) {
                    final branch = state.searchedBranches![index];
                    return ListTile(
                      title: Text(branch['name']),
                      onTap: () {
                        setState(() {
                          if (!_selectedBranches.any(
                            (e) => e['id'] == branch['id'],
                          )) {
                            _selectedBranches.add(branch);
                          }
                          _branchSearchController.clear();
                        });
                      },
                    );
                  },
                ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
        const SizedBox(height: 20),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: _selectedBranches.map((branch) {
            return _buildChip(branch['name'], () {
              setState(
                () => _selectedBranches.removeWhere(
                  (e) => e['id'] == branch['id'],
                ),
              );
            });
          }).toList(),
        ),
        const SizedBox(height: 32),
        _buildSecondaryButton('Add to all Branches', () {
          // Add to all branches logic
        }),
        const SizedBox(height: 40),
        Align(alignment: Alignment.centerRight, child: _buildNextButton()),
      ],
    );
  }

  Widget _buildStep4() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Menu Settings',
          style: GoogleFonts.lato(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Finalize the availability and visibility of your menu.',
          style: GoogleFonts.lato(fontSize: 16, color: Colors.black54),
        ),
        const SizedBox(height: 32),
        _buildSwitchRow(
          'Online Visibility',
          _isOnlineVisibility,
          (val) => setState(() => _isOnlineVisibility = val),
        ),
        const SizedBox(height: 16),
        _buildSwitchRow(
          'Menu Status',
          _isMenuStatus,
          (val) => setState(() => _isMenuStatus = val),
        ),
        const SizedBox(height: 16),
        _buildSwitchRow(
          'All Day',
          _isAllDay,
          (val) => setState(() => _isAllDay = val),
        ),
        if (!_isAllDay) ...[
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: _buildTimePicker('Starting Time', _startTimeController),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: _buildTimePicker('Ending Time', _endTimeController),
              ),
            ],
          ),
        ],
        const SizedBox(height: 50),
        Align(
          alignment: Alignment.centerRight,
          child: BlocBuilder<MenusBloc, MenusState>(
            builder: (context, state) {
              if (state is MenusLoading) {
                return const AppLoader();
              }
              return _buildNextButton(label: 'Finish');
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSearchField({
    required TextEditingController controller,
    required String hintText,
    required Function(String) onChanged,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF9FAFB),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          const Icon(Icons.search, color: Colors.black54),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: controller,
              onChanged: onChanged,
              style: GoogleFonts.lato(),
              decoration: InputDecoration(
                hintText: hintText,
                hintStyle: GoogleFonts.lato(color: Colors.black26),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChip(String label, VoidCallback onDelete) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: GoogleFonts.lato(fontSize: 15, fontWeight: FontWeight.w500),
          ),
          const SizedBox(width: 12),
          GestureDetector(
            onTap: onDelete,
            child: const Icon(Icons.close, size: 18, color: Colors.black54),
          ),
        ],
      ),
    );
  }

  Widget _buildNextButton({String label = 'Next'}) {
    return SizedBox(
      width: 180,
      height: 56,
      child: ElevatedButton(
        onPressed: _nextStep,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.redColor,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 2,
          shadowColor: AppColors.redColor.withOpacity(0.4),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              label,
              style: GoogleFonts.lato(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.5,
              ),
            ),
            if (label == 'Next') ...[
              const SizedBox(width: 8),
              const Icon(Icons.arrow_forward, size: 20),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildSecondaryButton(String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        decoration: BoxDecoration(
          color: const Color(0xFFFFD4C8).withOpacity(0.5),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          label,
          style: GoogleFonts.lato(
            color: AppColors.redColor,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildSwitchRow(
    String label,
    bool value,
    ValueChanged<bool> onChanged,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.lato(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        Switch(
          value: value,
          onChanged: onChanged,
          activeColor: AppColors.redColor,
        ),
      ],
    );
  }

  Widget _buildTimePicker(String label, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.lato(fontWeight: FontWeight.bold, fontSize: 14),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          readOnly: true,
          onTap: () async {
            final time = await showTimePicker(
              context: context,
              initialTime: TimeOfDay.now(),
            );
            if (time != null) {
              setState(() {
                controller.text =
                    '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
              });
            }
          },
          decoration: InputDecoration(
            suffixIcon: const Icon(Icons.access_time),
            filled: true,
            fillColor: const Color(0xFFF9FAFB),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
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
}
