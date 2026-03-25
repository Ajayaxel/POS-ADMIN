import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pos/core/utils/widgets/app_loader.dart';
import 'package:pos/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:pos/features/auth/presentation/bloc/auth_state.dart';
import 'package:pos/features/pos/domain/entities/register_entity.dart';
import 'package:pos/features/pos/presentation/bloc/pos_bloc.dart';
import 'package:pos/features/pos/presentation/bloc/pos_event.dart';
import 'package:pos/features/pos/presentation/bloc/pos_state.dart';
import 'package:pos/themes/appcolors.dart';

class RegisterFormDialog extends StatefulWidget {
  final RegisterEntity? register; // If null, it's for creating.

  const RegisterFormDialog({super.key, this.register});

  @override
  State<RegisterFormDialog> createState() => _RegisterFormDialogState();
}

class _RegisterFormDialogState extends State<RegisterFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _passwordController;
  late TextEditingController _passwordConfirmationController;
  late TextEditingController _codeController;

  int? _selectedBranchId;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.register?.name ?? '');
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _passwordConfirmationController = TextEditingController();
    _codeController = TextEditingController(text: widget.register?.code ?? '');
    _selectedBranchId = widget.register?.branchId;

    final authState = context.read<AuthBloc>().state;
    if (authState is Authenticated) {
      context.read<PosBloc>().add(GetRegisterFormData(authState.uniqueId));
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _passwordConfirmationController.dispose();
    _codeController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final authState = context.read<AuthBloc>().state;
    if (authState is! Authenticated) return;

    final Map<String, dynamic> data = {
      'name': _nameController.text,
      'email': _emailController.text,
      'password': _passwordController.text,
      'password_confirmation': _passwordConfirmationController.text,
    };

    if (widget.register == null) {
      data['branch_id'] = _selectedBranchId;
      data['code'] = _codeController.text;
      context.read<PosBloc>().add(CreateRegister(authState.uniqueId, data));
    } else {
      context.read<PosBloc>().add(
        UpdateRegister(authState.uniqueId, widget.register!.id, data),
      );
    }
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
            if (state is RegisterCreated || state is RegisterUpdated) {
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    state is RegisterCreated
                        ? 'Register created successfully'
                        : 'Register updated successfully',
                  ),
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
              current is RegisterFormDataLoaded ||
              current is PosError,
          builder: (context, state) {
            if (state is PosActionLoading && widget.register == null) {
              return const SizedBox(
                height: 300,
                child: Center(child: AppLoader()),
              );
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
                        widget.register == null
                            ? 'Create Register'
                            : 'Edit Register',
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

                  // Name Field
                  _buildLabel('Name'),
                  TextFormField(
                    controller: _nameController,
                    decoration: _inputDecoration('Enter name'),
                    validator: (v) => v!.isEmpty ? 'Name is required' : null,
                  ),
                  const SizedBox(height: 16),

                  if (widget.register == null) ...[
                    // Branch Dropdown
                    _buildLabel('Branch'),
                    _buildBranchDropdown(state),
                    const SizedBox(height: 16),

                    // Code Field
                    _buildLabel('Code'),
                    TextFormField(
                      controller: _codeController,
                      decoration: _inputDecoration('Enter code'),
                      validator: (v) => v!.isEmpty ? 'Code is required' : null,
                    ),
                    const SizedBox(height: 16),
                  ],

                  // Email Field
                  _buildLabel('Email'),
                  TextFormField(
                    controller: _emailController,
                    decoration: _inputDecoration('Enter email'),
                    validator: (v) => v!.isEmpty ? 'Email is required' : null,
                  ),
                  const SizedBox(height: 16),

                  // Passwords
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildLabel('Password'),
                            TextFormField(
                              controller: _passwordController,
                              obscureText: true,
                              decoration: _inputDecoration('Password'),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildLabel('Confirm Password'),
                            TextFormField(
                              controller: _passwordConfirmationController,
                              obscureText: true,
                              decoration: _inputDecoration('Confirm Password'),
                              validator: (v) {
                                if (v != _passwordController.text) {
                                  return 'Passwords do not match';
                                }
                                return null;
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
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
                              widget.register == null
                                  ? 'Create Register'
                                  : 'Update Register',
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

  Widget _buildBranchDropdown(PosState state) {
    if (state is PosActionLoading) {
      return const LinearProgressIndicator(color: AppColors.redColor);
    }

    if (state is RegisterFormDataLoaded) {
      return DropdownButtonFormField<int>(
        value: _selectedBranchId,
        decoration: _inputDecoration('Select Branch'),
        items: state.formData.branches.map((b) {
          return DropdownMenuItem(value: b.id, child: Text(b.name));
        }).toList(),
        onChanged: (val) {
          setState(() {
            _selectedBranchId = val;
          });
        },
        validator: (v) => v == null ? 'Branch is required' : null,
      );
    }

    // Default empty state or fallback if error
    return DropdownButtonFormField<int>(
      decoration: _inputDecoration('Select Branch').copyWith(enabled: false),
      items: const [],
      onChanged: null,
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
