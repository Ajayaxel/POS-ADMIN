import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pos/features/seating_plan/domain/entities/seating_plan_entity.dart';
import 'package:pos/features/seating_plan/presentation/bloc/seating_plan_bloc.dart';
import 'package:pos/features/seating_plan/presentation/bloc/seating_plan_event.dart';
import 'package:pos/features/seating_plan/presentation/bloc/seating_plan_state.dart';
import 'package:pos/themes/appcolors.dart';
import 'package:pos/core/utils/widgets/app_loader.dart';

class ZoneEditDialog extends StatefulWidget {
  final String uniqueId;
  final SeatingPlanZoneEntity? zone; // Null means create mode

  const ZoneEditDialog({super.key, required this.uniqueId, this.zone});

  static Future<void> show(
    BuildContext context, {
    required String uniqueId,
    SeatingPlanZoneEntity? zone,
  }) {
    return showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: '',
      pageBuilder: (context, anim1, anim2) {
        return Center(
          child: ZoneEditDialog(uniqueId: uniqueId, zone: zone),
        );
      },
    );
  }

  @override
  State<ZoneEditDialog> createState() => _ZoneEditDialogState();
}

class _ZoneEditDialogState extends State<ZoneEditDialog> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;

  int? _selectedBranchId;
  int? _selectedFloorId;
  bool _isActive = true;

  SeatingPlanBranchFormDataEntity? _selectedBranch;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.zone?.name ?? '');
    _isActive = widget.zone?.isActive ?? true;
    _selectedBranchId = widget.zone?.branch?.id ?? widget.zone?.branchId;
    _selectedFloorId = widget.zone?.floor?.id ?? widget.zone?.floorId;

    context.read<SeatingPlanBloc>().add(
      GetSeatingPlanZoneFormDataRequested(uniqueId: widget.uniqueId),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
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
            if (state is SeatingPlanZoneActionSuccess) {
              Navigator.pop(context);
            }
          },
          builder: (context, state) {
            if (state is! SeatingPlanZoneFormDataLoaded &&
                state is! SeatingPlanLoading &&
                state is! SeatingPlanZoneActionSuccess &&
                state is! SeatingPlanError) {
              // Initial load before form data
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

            if (state is SeatingPlanZoneFormDataLoaded) {
              // Initialize selections if they match form data
              if (_selectedBranch == null && _selectedBranchId != null) {
                try {
                  _selectedBranch = state.formData.branches.firstWhere(
                    (b) => b.id == _selectedBranchId,
                  );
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
                          widget.zone == null ? 'Create Zone' : 'Edit Zone',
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
                    _buildTextField('Zone Name', _nameController),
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
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Switch(
                          value: _isActive,
                          onChanged: (val) => setState(() => _isActive = val),
                          activeColor: AppColors.redColor,
                        ),
                        const SizedBox(width: 8),
                        Text('Is Active', style: GoogleFonts.lato()),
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
                            widget.zone == null ? 'Create' : 'Update',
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

  Widget _buildTextField(String label, TextEditingController controller) {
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
              _selectedFloorId = null;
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
        DropdownButtonFormField<int>(
          isExpanded: true,
          value: _selectedFloorId,
          items: (_selectedBranch?.floors ?? []).map((f) {
            return DropdownMenuItem(
              value: f.id,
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
                    _selectedFloorId = val;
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

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final data = {
        'name': _nameController.text,
        'branch_id': _selectedBranchId,
        'floor_id': _selectedFloorId,
        'is_active': _isActive,
      };

      if (widget.zone == null) {
        context.read<SeatingPlanBloc>().add(
          CreateSeatingPlanZoneRequested(uniqueId: widget.uniqueId, data: data),
        );
      } else {
        context.read<SeatingPlanBloc>().add(
          UpdateSeatingPlanZoneRequested(
            uniqueId: widget.uniqueId,
            zoneId: widget.zone!.id,
            data: data,
          ),
        );
      }
    }
  }
}
