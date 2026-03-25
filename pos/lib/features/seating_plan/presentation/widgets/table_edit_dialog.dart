import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pos/features/seating_plan/domain/entities/seating_plan_entity.dart';
import 'package:pos/features/seating_plan/presentation/bloc/seating_plan_bloc.dart';
import 'package:pos/features/seating_plan/presentation/bloc/seating_plan_event.dart';
import 'package:pos/features/seating_plan/presentation/bloc/seating_plan_state.dart';
import 'package:pos/themes/appcolors.dart';
import 'package:pos/core/utils/widgets/app_loader.dart';

class TableEditDialog extends StatefulWidget {
  final String uniqueId;
  final SeatingPlanTableEntity? table;

  const TableEditDialog({super.key, required this.uniqueId, this.table});

  static Future<void> show(
    BuildContext context, {
    required String uniqueId,
    SeatingPlanTableEntity? table,
  }) {
    return showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: '',
      pageBuilder: (context, anim1, anim2) {
        return Center(
          child: TableEditDialog(uniqueId: uniqueId, table: table),
        );
      },
    );
  }

  @override
  State<TableEditDialog> createState() => _TableEditDialogState();
}

class _TableEditDialogState extends State<TableEditDialog> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _capacityController;

  int? _selectedBranchId;
  String? _selectedFloorName;
  int? _selectedZoneId;
  int? _selectedShapeId;
  bool _isActive = true;

  SeatingPlanBranchFormDataEntity? _selectedBranch;
  SeatingPlanFloorFormDataEntity? _selectedFloor;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.table?.name ?? '');
    _capacityController = TextEditingController(
      text: widget.table?.capacity ?? '',
    );

    _selectedBranchId = widget.table?.branch?.id;
    _selectedFloorName = widget.table?.floor?.name;
    _selectedZoneId = widget.table?.zone?.id;
    // Assuming we don't have shape id in the entity, but we might matching name if needed
    // However, for creation we need shape_id.
    _isActive = widget.table?.isActive ?? true;

    context.read<SeatingPlanBloc>().add(
      GetSeatingPlanTableFormDataRequested(uniqueId: widget.uniqueId),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _capacityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Container(
        width: 500,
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
        child: BlocConsumer<SeatingPlanBloc, SeatingPlanState>(
          listener: (context, state) {
            if (state is SeatingPlanTableUpdateSuccess ||
                state is SeatingPlanTableActionSuccess) {
              Navigator.pop(context);
            }
          },
          builder: (context, state) {
            if (state is! SeatingPlanTableFormDataLoaded &&
                state is! SeatingPlanLoading &&
                state is! SeatingPlanTableUpdateSuccess &&
                state is! SeatingPlanTableActionSuccess &&
                state is! SeatingPlanError) {
              return const SizedBox(
                height: 300,
                child: Center(child: AppLoader()),
              );
            }

            if (state is SeatingPlanLoading) {
              return const SizedBox(
                height: 300,
                child: Center(child: AppLoader()),
              );
            }

            if (state is SeatingPlanTableFormDataLoaded) {
              // Initialize selections if they match form data
              if (_selectedBranch == null && _selectedBranchId != null) {
                try {
                  _selectedBranch = state.formData.branches.firstWhere(
                    (b) => b.id == _selectedBranchId,
                  );
                  if (_selectedFloorName != null) {
                    try {
                      _selectedFloor = _selectedBranch!.floors.firstWhere(
                        (f) => f.name == _selectedFloorName,
                      );
                    } catch (_) {}
                  }
                } catch (_) {}
              }

              // Try to match shape if in edit mode
              if (_selectedShapeId == null && widget.table?.shape != null) {
                try {
                  _selectedShapeId = state.formData.shapes
                      .firstWhere((s) => s.name == widget.table!.shape)
                      .id;
                } catch (_) {}
              }

              return Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          widget.table == null ? 'Create Table' : 'Edit Table',
                          style: GoogleFonts.lato(
                            fontSize: 20,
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
                    _buildTextField('Table Name', _nameController),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: _buildBranchDropdown(state.formData.branches),
                        ),
                        const SizedBox(width: 16),
                        Expanded(child: _buildFloorDropdown()),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(child: _buildZoneDropdown()),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _buildShapeDropdown(state.formData.shapes),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: _buildTextField(
                            'Capacity',
                            _capacityController,
                            isNumber: true,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Status',
                                style: GoogleFonts.lato(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  Switch(
                                    value: _isActive,
                                    onChanged: (val) =>
                                        setState(() => _isActive = val),
                                    activeColor: AppColors.redColor,
                                  ),
                                  const SizedBox(width: 8),
                                  Text('Is Active', style: GoogleFonts.lato()),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 32),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text(
                            'Cancel',
                            style: GoogleFonts.lato(color: Colors.grey),
                          ),
                        ),
                        const SizedBox(width: 16),
                        ElevatedButton(
                          onPressed: _submitForm,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.redColor,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 32,
                              vertical: 16,
                            ),
                          ),
                          child: Text(
                            widget.table == null ? 'Create' : 'Update',
                            style: GoogleFonts.lato(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            }

            if (state is SeatingPlanError) {
              return Center(
                child: Text(
                  state.message,
                  style: const TextStyle(color: Colors.red),
                ),
              );
            }

            return const Center(child: Text('Failed to load form data'));
          },
        ),
      ),
    );
  }

  Widget _buildTextField(
    String label,
    TextEditingController controller, {
    bool isNumber = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.lato(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          keyboardType: isNumber ? TextInputType.number : TextInputType.text,
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
          ),
          validator: (value) =>
              value == null || value.isEmpty ? 'Field required' : null,
        ),
      ],
    );
  }

  Widget _buildBranchDropdown(List<SeatingPlanBranchFormDataEntity> branches) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Branch',
          style: GoogleFonts.lato(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<int>(
          isExpanded: true,
          value: _selectedBranchId,
          items: branches.map((b) {
            return DropdownMenuItem(
              value: b.id,
              child: Text(
                b.name,
                style: GoogleFonts.lato(),
                overflow: TextOverflow.ellipsis,
              ),
            );
          }).toList(),
          onChanged: (val) {
            setState(() {
              _selectedBranchId = val;
              _selectedBranch = branches.firstWhere((b) => b.id == val);
              _selectedFloorName = null;
              _selectedFloor = null;
              _selectedZoneId = null;
            });
          },
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
          ),
          validator: (value) => value == null ? 'Required' : null,
        ),
      ],
    );
  }

  Widget _buildFloorDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Floor',
          style: GoogleFonts.lato(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          isExpanded: true,
          value: _selectedFloorName,
          items: (_selectedBranch?.floors ?? []).map((f) {
            return DropdownMenuItem(
              value: f.name,
              child: Text(
                f.name,
                style: GoogleFonts.lato(),
                overflow: TextOverflow.ellipsis,
              ),
            );
          }).toList(),
          onChanged: _selectedBranch == null
              ? null
              : (val) {
                  setState(() {
                    _selectedFloorName = val;
                    _selectedFloor = _selectedBranch!.floors.firstWhere(
                      (f) => f.name == val,
                    );
                    _selectedZoneId = null;
                  });
                },
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
            hintText: 'Select Floor',
          ),
          validator: (value) => value == null ? 'Required' : null,
        ),
      ],
    );
  }

  Widget _buildZoneDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Zone',
          style: GoogleFonts.lato(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<int>(
          isExpanded: true,
          value: _selectedZoneId,
          items: (_selectedFloor?.zones ?? []).map((z) {
            return DropdownMenuItem(
              value: z.id,
              child: Text(
                z.name,
                style: GoogleFonts.lato(),
                overflow: TextOverflow.ellipsis,
              ),
            );
          }).toList(),
          onChanged: _selectedFloor == null
              ? null
              : (val) {
                  setState(() {
                    _selectedZoneId = val;
                  });
                },
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
            hintText: 'Select Zone',
          ),
          validator: (value) => value == null ? 'Required' : null,
        ),
      ],
    );
  }

  Widget _buildShapeDropdown(List<SeatingPlanShapeEntity> shapes) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Shape',
          style: GoogleFonts.lato(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<int>(
          isExpanded: true,
          value: _selectedShapeId,
          items: shapes.map((s) {
            return DropdownMenuItem(
              value: s.id,
              child: Text(
                s.name,
                style: GoogleFonts.lato(),
                overflow: TextOverflow.ellipsis,
              ),
            );
          }).toList(),
          onChanged: (val) {
            setState(() {
              _selectedShapeId = val;
            });
          },
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
            hintText: 'Select Shape',
          ),
          validator: (value) => value == null ? 'Required' : null,
        ),
      ],
    );
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      if (widget.table == null) {
        final data = {
          'name': _nameController.text,
          'zone_id': _selectedZoneId,
          'shape_id': _selectedShapeId,
          'capacity': int.tryParse(_capacityController.text) ?? 0,
          'is_active': _isActive,
        };
        context.read<SeatingPlanBloc>().add(
          CreateSeatingPlanTableRequested(
            uniqueId: widget.uniqueId,
            data: data,
          ),
        );
      } else {
        final data = {
          'name': _nameController.text,
          'zone_id': _selectedZoneId,
          'capacity': int.tryParse(_capacityController.text) ?? 0,
          'branches': _selectedBranchId,
          'floors': _selectedFloorName,
          'is_active': _isActive,
          if (_selectedShapeId != null) 'shape_id': _selectedShapeId,
        };

        context.read<SeatingPlanBloc>().add(
          UpdateSeatingPlanTableRequested(
            uniqueId: widget.uniqueId,
            tableId: widget.table!.id,
            data: data,
          ),
        );
      }
    }
  }
}
