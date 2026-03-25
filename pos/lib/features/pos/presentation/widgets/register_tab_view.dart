import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../domain/entities/register_entity.dart';
import '../bloc/pos_bloc.dart';
import '../bloc/pos_event.dart';
import '../bloc/pos_state.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_state.dart';
import '../../../../core/utils/widgets/app_loader.dart';
import 'register_form_dialog.dart';

class RegisterTabView extends StatefulWidget {
  const RegisterTabView({super.key});

  @override
  State<RegisterTabView> createState() => _RegisterTabViewState();
}

class _RegisterTabViewState extends State<RegisterTabView> {
  @override
  void initState() {
    super.initState();
    final authState = context.read<AuthBloc>().state;
    final posState = context.read<PosBloc>().state;

    if (authState is Authenticated) {
      if (posState is! PosLoaded) {
        context.read<PosBloc>().add(GetRegisters(authState.uniqueId));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PosBloc, PosState>(
      buildWhen: (previous, current) {
        return current is PosLoading ||
            current is PosLoaded ||
            current is PosError;
      },
      builder: (context, state) {
        if (state is PosLoading) {
          return const AppLoader();
        } else if (state is PosLoaded) {
          return _buildTable(state.registers);
        } else if (state is PosError) {
          return Center(child: Text(state.message));
        }
        return const Center(child: Text('No data found'));
      },
    );
  }

  Widget _buildTable(List<RegisterEntity> registers) {
    return Column(
      children: [
        // Header
        Container(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          decoration: const BoxDecoration(
            color: Color(0xFFF8F9FA),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(8),
              topRight: Radius.circular(8),
            ),
          ),
          child: Row(
            children: [
              _buildHeaderCell('Name', flex: 3),
              _buildHeaderCell('Branch', flex: 2),
              _buildHeaderCell('Code', flex: 2),
              _buildHeaderCell('Status', flex: 2),
              _buildHeaderCell('Created At', flex: 4),
              _buildHeaderCell('Updated At', flex: 4),
              _buildHeaderCell('Action', flex: 3, isLast: true),
            ],
          ),
        ),
        // Rows
        Expanded(
          child: Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(8),
                bottomRight: Radius.circular(8),
              ),
            ),
            child: ListView.builder(
              itemCount: registers.length,
              itemBuilder: (context, index) {
                final register = registers[index];
                return Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 12,
                    horizontal: 24,
                  ),
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: Colors.grey[100]!, width: 1),
                    ),
                  ),
                  child: Row(
                    children: [
                      _buildCell(register.name, flex: 3),
                      _buildCell(register.branch, flex: 2),
                      _buildCell(register.code, flex: 2),
                      _buildStatusCell(register.status, flex: 2),
                      _buildCell(register.createdAt, flex: 4),
                      _buildCell(register.updatedAt, flex: 4),
                      _buildActionCell(register, flex: 3),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeaderCell(
    String label, {
    required int flex,
    bool isLast = false,
  }) {
    return Expanded(
      flex: flex,
      child: Text(
        label,
        textAlign: isLast ? TextAlign.center : TextAlign.start,
        style: GoogleFonts.lato(
          fontWeight: FontWeight.bold,
          color: Colors.black,
          fontSize: 14,
        ),
      ),
    );
  }

  Widget _buildCell(String value, {required int flex}) {
    return Expanded(
      flex: flex,
      child: Text(
        value,
        style: GoogleFonts.lato(color: Colors.grey[600], fontSize: 14),
      ),
    );
  }

  Widget _buildStatusCell(String status, {required int flex}) {
    return Expanded(
      flex: flex,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFE8F5E9),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              status,
              style: GoogleFonts.lato(
                color: const Color(0xFF4CAF50),
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionCell(RegisterEntity register, {required int flex}) {
    return Expanded(
      flex: flex,
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: 8,
        children: [
          IconButton(
            constraints: const BoxConstraints(),
            padding: EdgeInsets.zero,
            icon: const Icon(Icons.edit_outlined, color: Colors.blue, size: 20),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => RegisterFormDialog(register: register),
              ).then((_) {
                final authState = context.read<AuthBloc>().state;
                if (authState is Authenticated) {
                  context.read<PosBloc>().add(GetRegisters(authState.uniqueId));
                }
              });
            },
          ),
          IconButton(
            constraints: const BoxConstraints(),
            padding: EdgeInsets.zero,
            icon: const Icon(Icons.delete_outline, color: Colors.red, size: 20),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Delete Register'),
                  content: const Text(
                    'Are you sure you want to delete this register?',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancel'),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                        final authState = context.read<AuthBloc>().state;
                        if (authState is Authenticated) {
                          context.read<PosBloc>().add(
                            DeleteRegister(authState.uniqueId, register.id),
                          );
                        }
                      },
                      child: const Text(
                        'Delete',
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
