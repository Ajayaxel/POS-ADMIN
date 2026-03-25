import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pos/core/utils/widgets/app_loader.dart';
import 'package:pos/features/menus/domain/entities/menu_entity.dart';
import 'package:pos/features/menus/domain/entities/menu_form_data_entity.dart';
import 'package:pos/features/menus/domain/entities/menu_item_entity.dart';
import 'package:pos/features/menus/domain/usecases/menu_params.dart';
import 'package:pos/features/menus/presentation/bloc/menus_bloc.dart';
import 'package:pos/features/menus/presentation/bloc/menus_event.dart';
import 'package:pos/features/menus/presentation/bloc/menus_state.dart';
import 'package:pos/themes/appcolors.dart';

class MenuEditDialog extends StatefulWidget {
  final String uniqueId;
  final MenuEntity? menu;

  const MenuEditDialog({super.key, required this.uniqueId, this.menu});

  static Future<void> show(
    BuildContext context, {
    required String uniqueId,
    MenuEntity? menu,
  }) {
    return showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: '',
      pageBuilder: (context, anim1, anim2) {
        return Center(
          child: MenuEditDialog(uniqueId: uniqueId, menu: menu),
        );
      },
    );
  }

  @override
  State<MenuEditDialog> createState() => _MenuEditDialogState();
}

class _MenuEditDialogState extends State<MenuEditDialog> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _startTimeController;
  late TextEditingController _endTimeController;
  late TextEditingController _dateController;

  bool _isOnlineVisibility = true;
  bool _isMenuStatus = true;
  bool _isAllDay = true;

  MenuFormDataEntity? _formData;
  List<MenuItemEntity>? _availableItems;
  List<int> _selectedMenuItemIds = [];
  List<int> _selectedBranchIds = [];

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.menu?.name ?? '');
    _startTimeController = TextEditingController(
      text: widget.menu?.startingTime ?? '08:00',
    );
    _endTimeController = TextEditingController(
      text: widget.menu?.endingTime ?? '11:00',
    );
    _dateController = TextEditingController(text: widget.menu?.date ?? '');

    _isOnlineVisibility = widget.menu?.isOnlineVisibility ?? true;
    _isMenuStatus = widget.menu?.isMenuStatus ?? true;
    _isAllDay = widget.menu?.isAllDay ?? true;

    // In a real app, we might need to fetch the existing selected IDs from a detail API if not in the list entity
    // But for now, we'll assume they are handled or we'll allow selecting new ones.

    context.read<MenusBloc>().add(FetchMenuFormData(widget.uniqueId));
    context.read<MenusBloc>().add(FetchMenuItems(widget.uniqueId));
  }

  @override
  void dispose() {
    _nameController.dispose();
    _startTimeController.dispose();
    _endTimeController.dispose();
    _dateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Container(
        width: 600,
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.9,
        ),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: BlocConsumer<MenusBloc, MenusState>(
          listener: (context, state) {
            if (state is MenusActionSuccess) {
              Navigator.pop(context);
            }
          },
          builder: (context, state) {
            if (state is MenusLoaded) {
              if (state.formData != null) _formData = state.formData;
              if (state.items != null) _availableItems = state.items;
            }

            if (_formData == null || _availableItems == null) {
              if (state is MenusError) {
                return Center(
                  child: Text(
                    state.message,
                    style: const TextStyle(color: Colors.red),
                  ),
                );
              }
              return const SizedBox(
                height: 300,
                child: Center(child: AppLoader()),
              );
            }

            return Form(
              key: _formKey,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeader(),
                    const SizedBox(height: 24),
                    _buildTextField(
                      'Menu Name',
                      _nameController,
                      hint: 'e.g. Breakfast Menu',
                    ),
                    const SizedBox(height: 16),
                    _buildSwitchRow(
                      'Online Visibility',
                      _isOnlineVisibility,
                      (val) => setState(() => _isOnlineVisibility = val),
                    ),
                    const SizedBox(height: 8),
                    _buildSwitchRow(
                      'Menu Status',
                      _isMenuStatus,
                      (val) => setState(() => _isMenuStatus = val),
                    ),
                    const SizedBox(height: 8),
                    _buildSwitchRow(
                      'All Day',
                      _isAllDay,
                      (val) => setState(() => _isAllDay = val),
                    ),
                    if (!_isAllDay) ...[
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: _buildTimePicker(
                              'Starting Time',
                              _startTimeController,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildTimePicker(
                              'Ending Time',
                              _endTimeController,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      _buildDatePicker('Date', _dateController),
                    ],
                    const SizedBox(height: 24),
                    _buildMultiSelectSection<BranchEntity>(
                      'Branches',
                      _formData!.branches,
                      (b) => b.id,
                      (b) => b.name,
                      _selectedBranchIds,
                      (ids) => setState(() => _selectedBranchIds = ids),
                    ),
                    const SizedBox(height: 24),
                    _buildMultiSelectSection<MenuItemEntity>(
                      'Menu Items',
                      _availableItems!,
                      (i) => i.id,
                      (i) => i.name,
                      _selectedMenuItemIds,
                      (ids) => setState(() => _selectedMenuItemIds = ids),
                    ),
                    const SizedBox(height: 32),
                    _buildActions(),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          widget.menu == null ? 'Create Menu' : 'Edit Menu',
          style: GoogleFonts.lato(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.close),
        ),
      ],
    );
  }

  Widget _buildTextField(
    String label,
    TextEditingController controller, {
    String? hint,
  }) {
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
          decoration: InputDecoration(
            hintText: hint,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
          ),
          validator: (val) => val == null || val.isEmpty ? 'Required' : null,
        ),
      ],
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
          style: GoogleFonts.lato(fontWeight: FontWeight.w600, fontSize: 14),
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
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDatePicker(String label, TextEditingController controller) {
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
            final date = await showDatePicker(
              context: context,
              initialDate: DateTime.now(),
              firstDate: DateTime.now(),
              lastDate: DateTime.now().add(const Duration(days: 365)),
            );
            if (date != null) {
              setState(() {
                controller.text = date.toIso8601String().split('T')[0];
              });
            }
          },
          decoration: InputDecoration(
            suffixIcon: const Icon(Icons.calendar_today),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
            hintText: 'YYYY-MM-DD',
          ),
        ),
      ],
    );
  }

  Widget _buildMultiSelectSection<T>(
    String label,
    List<T> items,
    int Function(T) getId,
    String Function(T) getName,
    List<int> selectedIds,
    ValueChanged<List<int>> onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.lato(fontWeight: FontWeight.bold, fontSize: 14),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: items.map((item) {
            final id = getId(item);
            final name = getName(item);
            final isSelected = selectedIds.contains(id);
            return FilterChip(
              label: Text(name),
              selected: isSelected,
              onSelected: (selected) {
                final newIds = List<int>.from(selectedIds);
                if (selected) {
                  newIds.add(id);
                } else {
                  newIds.remove(id);
                }
                onChanged(newIds);
              },
              selectedColor: AppColors.redColor.withOpacity(0.2),
              checkmarkColor: AppColors.redColor,
              labelStyle: GoogleFonts.lato(
                color: isSelected ? AppColors.redColor : Colors.black87,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildActions() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text('Cancel', style: GoogleFonts.lato(color: Colors.grey)),
        ),
        const SizedBox(width: 16),
        ElevatedButton(
          onPressed: _submitForm,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.redColor,
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Text(
            widget.menu == null ? 'Create' : 'Update',
            style: GoogleFonts.lato(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final params = MenuParams(
        id: widget.menu?.id,
        name: _nameController.text,
        image: null,
        isOnlineVisibility: _isOnlineVisibility,
        isMenuStatus: _isMenuStatus,
        isAllDay: _isAllDay,
        startingTime: _isAllDay
            ? '00:00'
            : (_startTimeController.text.isEmpty
                  ? '08:00'
                  : _startTimeController.text),
        endingTime: _isAllDay
            ? '23:59'
            : (_endTimeController.text.isEmpty
                  ? '23:59'
                  : _endTimeController.text),
        date: _isAllDay
            ? null
            : (_dateController.text.isEmpty ? null : _dateController.text),
        menuItemIds: _selectedMenuItemIds,
        branchIds: _selectedBranchIds,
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
  }
}
