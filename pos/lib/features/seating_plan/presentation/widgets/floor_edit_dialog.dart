import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pos/features/seating_plan/domain/entities/seating_plan_entity.dart';
import 'package:pos/features/seating_plan/presentation/bloc/seating_plan_bloc.dart';
import 'package:pos/features/seating_plan/presentation/bloc/seating_plan_event.dart';
import 'package:pos/features/seating_plan/presentation/bloc/seating_plan_state.dart';
import 'package:pos/themes/appcolors.dart';
import 'package:pos/core/utils/widgets/app_loader.dart';

class FloorEditDialog extends StatefulWidget {
  final String uniqueId;
  final SeatingPlanFloorEntity? floor; // Null means create mode

  const FloorEditDialog({super.key, required this.uniqueId, this.floor});

  static Future<void> show(
    BuildContext context, {
    required String uniqueId,
    SeatingPlanFloorEntity? floor,
  }) {
    return showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: '',
      pageBuilder: (context, anim1, anim2) {
        return Center(
          child: FloorEditDialog(uniqueId: uniqueId, floor: floor),
        );
      },
    );
  }

  @override
  State<FloorEditDialog> createState() => _FloorEditDialogState();
}

class _FloorEditDialogState extends State<FloorEditDialog> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;

  int? _selectedBranchId;
  bool _isActive = true;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.floor?.name ?? '');
    _isActive = widget.floor?.isActive ?? true;
    _selectedBranchId = widget.floor?.branch?.id;

    context.read<SeatingPlanBloc>().add(
      GetSeatingPlanFloorFormDataRequested(uniqueId: widget.uniqueId),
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
        width: 450,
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
            if (state is SeatingPlanFloorActionSuccess) {
              Navigator.pop(context);
            }
          },
          builder: (context, state) {
            if (state is! SeatingPlanFloorFormDataLoaded &&
                state is! SeatingPlanLoading &&
                state is! SeatingPlanFloorActionSuccess &&
                state is! SeatingPlanError) {
              return const SizedBox(
                height: 250,
                child: Center(child: AppLoader()),
              );
            }

            if (state is SeatingPlanLoading) {
              return const SizedBox(
                height: 250,
                child: Center(child: AppLoader()),
              );
            }

            if (state is SeatingPlanFloorFormDataLoaded) {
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
                          widget.floor == null ? 'Create Floor' : 'Edit Floor',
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
                    _buildTextField('Floor Name', _nameController),
                    const SizedBox(height: 16),
                    _buildBranchDropdown(state.formData.branches),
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
                            widget.floor == null ? 'Create' : 'Update',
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

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final data = {
        'name': _nameController.text,
        'branch_id': _selectedBranchId,
        'is_active': _isActive,
      };

      if (widget.floor == null) {
        context.read<SeatingPlanBloc>().add(
          CreateSeatingPlanFloorRequested(
            uniqueId: widget.uniqueId,
            data: data,
          ),
        );
      } else {
        context.read<SeatingPlanBloc>().add(
          UpdateSeatingPlanFloorRequested(
            uniqueId: widget.uniqueId,
            floorId: widget.floor!.id,
            data: data,
          ),
        );
      }
    }
  }
}
