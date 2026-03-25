import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pos/core/utils/widgets/app_loader.dart';
import 'package:pos/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:pos/features/auth/presentation/bloc/auth_state.dart';
import 'package:pos/features/pos/presentation/bloc/pos_bloc.dart';
import 'package:pos/features/pos/presentation/bloc/pos_event.dart';
import 'package:pos/features/pos/presentation/bloc/pos_state.dart';
import 'package:pos/themes/appcolors.dart';
import '../../domain/entities/register_form_data_entity.dart';
import '../../domain/entities/register_entity.dart';

class CreateSessionDialog extends StatefulWidget {
  const CreateSessionDialog({super.key});

  @override
  State<CreateSessionDialog> createState() => _CreateSessionDialogState();
}

class _CreateSessionDialogState extends State<CreateSessionDialog> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _openingFloatController;
  late TextEditingController _notesController;

  int? _selectedBranchId;
  int? _selectedRegisterId;

  List<RegisterEntity> _filteredRegisters = [];

  @override
  void initState() {
    super.initState();
    _openingFloatController = TextEditingController();
    _notesController = TextEditingController();

    final authState = context.read<AuthBloc>().state;
    if (authState is Authenticated) {
      context.read<PosBloc>().add(GetSessionFormData(authState.uniqueId));
    }
  }

  @override
  void dispose() {
    _openingFloatController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final authState = context.read<AuthBloc>().state;
    if (authState is! Authenticated) return;

    final Map<String, dynamic> data = {
      'branch_id': _selectedBranchId,
      'pos_register_id': _selectedRegisterId,
      'opening_float': _openingFloatController.text,
      'notes': _notesController.text,
    };

    context.read<PosBloc>().add(CreateSession(authState.uniqueId, data));
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        width: 500,
        padding: const EdgeInsets.all(24),
        child: BlocConsumer<PosBloc, PosState>(
          listener: (context, state) {
            if (state is SessionCreated) {
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Session created successfully'),
                  backgroundColor: Colors.green,
                ),
              );
            } else if (state is PosError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.red,
                ),
              );
            }
          },
          buildWhen: (previous, current) =>
              current is PosActionLoading ||
              current is SessionFormDataLoaded ||
              current is PosError,
          builder: (context, state) {
            if (state is PosActionLoading) {
              return const SizedBox(
                height: 300,
                child: Center(child: AppLoader()),
              );
            }

            List<RegisterBranchEntity> branches = [];
            List<RegisterEntity> allRegisters = [];

            if (state is SessionFormDataLoaded) {
              branches = state.branches;
              allRegisters = state.registers;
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
                        'Create Session',
                        style: GoogleFonts.lato(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.close),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Branch Dropdown
                  _buildLabel('Branch'),
                  DropdownButtonFormField<int>(
                    value: _selectedBranchId,
                    decoration: _inputDecoration('Select Branch'),
                    items: branches.map((b) {
                      return DropdownMenuItem(value: b.id, child: Text(b.name));
                    }).toList(),
                    onChanged: (val) {
                      setState(() {
                        _selectedBranchId = val;
                        _selectedRegisterId = null;
                        if (val != null) {
                          _filteredRegisters = allRegisters
                              .where((reg) => reg.branchId == val)
                              .toList();
                        } else {
                          _filteredRegisters = [];
                        }
                      });
                    },
                    validator: (v) => v == null ? 'Branch is required' : null,
                  ),
                  const SizedBox(height: 16),

                  // Register Dropdown
                  _buildLabel('POS Register'),
                  DropdownButtonFormField<int>(
                    value: _selectedRegisterId,
                    decoration: _inputDecoration('Select Register'),
                    items: _filteredRegisters.map((reg) {
                      return DropdownMenuItem(
                        value: reg.id,
                        child: Text(reg.name),
                      );
                    }).toList(),
                    onChanged: (val) {
                      setState(() {
                        _selectedRegisterId = val;
                      });
                    },
                    validator: (v) => v == null ? 'Register is required' : null,
                  ),
                  const SizedBox(height: 16),

                  // Opening Float Field
                  _buildLabel('Opening Float'),
                  TextFormField(
                    controller: _openingFloatController,
                    decoration: _inputDecoration('Enter amount'),
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    validator: (v) =>
                        v!.isEmpty ? 'Opening float is required' : null,
                  ),
                  const SizedBox(height: 16),

                  // Notes Field
                  _buildLabel('Notes'),
                  TextFormField(
                    controller: _notesController,
                    decoration: _inputDecoration('Enter notes'),
                    maxLines: 3,
                  ),
                  const SizedBox(height: 32),

                  // Submit Button
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: state is PosActionLoading ? null : _submit,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.redColor,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: state is PosActionLoading
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            )
                          : Text(
                              'Create Session',
                              style: GoogleFonts.lato(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        text,
        style: GoogleFonts.lato(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: Colors.grey[800],
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: GoogleFonts.lato(color: Colors.grey[400]),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: Colors.grey[300]!),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: Colors.grey[300]!),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppColors.redColor),
      ),
    );
  }
}
