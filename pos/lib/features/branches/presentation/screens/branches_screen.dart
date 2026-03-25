import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pos/core/utils/widgets/app_loader.dart';
import 'package:pos/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:pos/features/auth/presentation/bloc/auth_state.dart';
import 'package:pos/features/branches/domain/entities/branch_entity.dart';
import 'package:pos/features/branches/presentation/bloc/branches_bloc.dart';
import 'package:pos/features/branches/presentation/bloc/branches_event.dart';
import 'package:pos/features/branches/presentation/bloc/branches_state.dart';
import 'package:pos/core/utils/widgets/delete_dialog.dart';
import 'package:pos/core/utils/widgets/app_toast.dart';
import 'package:pos/themes/appcolors.dart';
import 'package:intl/intl.dart';
import 'package:pos/features/branches/presentation/widgets/create_branch_stepper.dart';
import 'package:pos/features/branches/presentation/widgets/branch_view_dialog.dart';

class BranchesScreen extends StatefulWidget {
  const BranchesScreen({super.key});

  @override
  State<BranchesScreen> createState() => _BranchesScreenState();
}

class _BranchesScreenState extends State<BranchesScreen> {
  bool _isCreating = false;
  BranchEntity? _editingBranch;

  @override
  void initState() {
    super.initState();
    _fetchBranches();
  }

  void _fetchBranches() {
    final uniqueId = _getUniqueId();
    if (uniqueId != null) {
      context.read<BranchesBloc>().add(GetBranchesRequested(uniqueId));
    }
  }

  String? _getUniqueId() {
    final authState = context.read<AuthBloc>().state;
    if (authState is LoginSuccess) return authState.uniqueId;
    if (authState is Authenticated) return authState.uniqueId;
    if (authState is FindOrganizationSuccess)
      return authState.organization.uniqueId;
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isMobile = constraints.maxWidth < 768;

        return BlocListener<BranchesBloc, BranchesState>(
          listener: (context, state) {
            if (state is BranchDeleteSuccess ||
                state is BranchesActionSuccess) {
              final message = state is BranchDeleteSuccess
                  ? 'Branch deleted successfully'
                  : (state as BranchesActionSuccess).message;
              AppToast.showSuccess(context, message);
              setState(() {
                _isCreating = false;
                _editingBranch = null;
              });
              _fetchBranches();
            } else if (state is BranchDeleteError) {
              AppToast.showError(context, state.message);
            } else if (state is BranchesError) {
              AppToast.showError(context, state.message);
            }
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildTopBar(isMobile),
                const SizedBox(height: 24),
                if (!_isCreating) ...[
                  _buildCreateButton(),
                  const SizedBox(height: 24),
                  Expanded(
                    child: BlocBuilder<BranchesBloc, BranchesState>(
                      builder: (context, state) {
                        if (state is BranchesLoading ||
                            state is BranchDeleteLoading) {
                          return const Center(child: AppLoader());
                        } else if (state is BranchesError) {
                          return Center(child: Text(state.message));
                        } else if (state is BranchesLoaded) {
                          if (state.branches == null ||
                              state.branches!.isEmpty) {
                            return const Center(
                              child: Text('No branches found'),
                            );
                          }
                          return _buildBranchesTable(
                            constraints.maxWidth,
                            state.branches!,
                          );
                        }
                        return const SizedBox.shrink();
                      },
                    ),
                  ),
                ] else ...[
                  Expanded(
                    child: CreateBranchStepper(
                      uniqueId: _getUniqueId() ?? '',
                      branch: _editingBranch,
                      onBack: () {
                        setState(() {
                          _isCreating = false;
                          _editingBranch = null;
                        });
                      },
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildTopBar(bool isMobile) {
    return Row(
      children: [
        Text(
          'Branches',
          style: GoogleFonts.lato(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        const Spacer(),
        _buildSearchBar(isMobile),
        const SizedBox(width: 12),
        _buildFilterButton(),
      ],
    );
  }

  Widget _buildSearchBar(bool isMobile) {
    return Container(
      width: isMobile ? 150 : 260,
      height: 42,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F6FA),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        children: [
          const Icon(Icons.search, color: Colors.black54, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search',
                hintStyle: GoogleFonts.lato(
                  color: Colors.grey[400],
                  fontSize: 14,
                ),
                border: InputBorder.none,
                isDense: true,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterButton() {
    return Container(
      height: 42,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F6FA),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        children: [
          Text(
            'Filter: All',
            style: GoogleFonts.lato(
              color: Colors.black,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(width: 8),
          const Icon(
            Icons.keyboard_arrow_down,
            color: Colors.black54,
            size: 18,
          ),
        ],
      ),
    );
  }

  Widget _buildCreateButton() {
    return Align(
      alignment: Alignment.centerRight,
      child: SizedBox(
        height: 42,
        child: ElevatedButton(
          onPressed: () {
            setState(() {
              _isCreating = true;
              _editingBranch = null;
            });
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.redColor,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6),
            ),
            elevation: 0,
          ),
          child: Text(
            '+ Create Branche',
            style: GoogleFonts.lato(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBranchesTable(double screenWidth, List<BranchEntity> branches) {
    final columns = [
      'Name',
      'Phone',
      'Location',
      'Region',
      'Status',
      'Created At',
      'Action',
    ];

    return Column(
      children: [
        // Table Header
        Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          decoration: const BoxDecoration(color: Color(0xFFF5F6FA)),
          child: Row(
            children: columns.map((col) {
              return Expanded(
                flex: _getColumnFlex(col),
                child: Text(
                  col,
                  style: GoogleFonts.lato(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              );
            }).toList(),
          ),
        ),
        // Table Rows
        Expanded(
          child: ListView.builder(
            itemCount: branches.length,
            itemBuilder: (context, index) {
              return _buildTableRow(branches[index]);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildTableRow(BranchEntity branch) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFF5F6FA), width: 1)),
      ),
      child: Row(
        children: [
          Expanded(
            flex: _getColumnFlex('Name'),
            child: Text(
              branch.name,
              style: GoogleFonts.lato(fontSize: 14, color: Colors.grey[600]),
            ),
          ),
          Expanded(
            flex: _getColumnFlex('Phone'),
            child: Text(
              branch.phone ?? 'N/A',
              style: GoogleFonts.lato(fontSize: 14, color: Colors.grey[600]),
            ),
          ),
          Expanded(
            flex: _getColumnFlex('Location'),
            child: Text(
              branch.address ?? 'N/A',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.lato(fontSize: 14, color: Colors.grey[600]),
            ),
          ),
          Expanded(
            flex: _getColumnFlex('Region'),
            child: Text(
              // Assuming region might be derived or used from address/country for now
              branch.address?.split(',').last.trim() ?? 'N/A',
              style: GoogleFonts.lato(fontSize: 14, color: Colors.grey[600]),
            ),
          ),
          Expanded(
            flex: _getColumnFlex('Status'),
            child: _buildStatusBadge(branch.isActive ? 'Active' : 'Inactive'),
          ),
          Expanded(
            flex: _getColumnFlex('Created At'),
            child: Text(
              DateFormat('yyyy-MM-dd hh:mm a').format(branch.createdAt),
              style: GoogleFonts.lato(fontSize: 14, color: Colors.grey[600]),
            ),
          ),
          Expanded(
            flex: _getColumnFlex('Action'),
            child: Row(
              children: [
                InkWell(
                  onTap: () => BranchViewDialog.show(context, branch),
                  child: Icon(
                    Icons.visibility,
                    color: Colors.green[600],
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                InkWell(
                  onTap: () {
                    setState(() {
                      _isCreating = true;
                      _editingBranch = branch;
                    });
                  },
                  child: Icon(
                    Icons.edit_square,
                    color: Colors.blue[600],
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                InkWell(
                  onTap: () => _onDeleteBranch(branch),
                  child: Icon(
                    Icons.delete,
                    color: AppColors.redColor,
                    size: 20,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _onDeleteBranch(BranchEntity branch) {
    DeleteDialog.show(
      context,
      title: 'Delete Branch',
      content: 'Are you sure you want to delete branch "${branch.name}"?',
      onConfirm: () {
        final uniqueId = _getUniqueId();
        if (uniqueId != null) {
          context.read<BranchesBloc>().add(
            DeleteBranchRequested(
              uniqueId: uniqueId,
              branchId: branch.id.toString(),
            ),
          );
        }
      },
    );
  }

  Widget _buildStatusBadge(String status) {
    bool isActive = status == 'Active';
    return UnconstrainedBox(
      alignment: Alignment.centerLeft,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isActive ? const Color(0xFFD1FAE5) : const Color(0xFFFEE2E2),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Text(
          status,
          style: GoogleFonts.lato(
            color: isActive ? const Color(0xFF059669) : const Color(0xFFDC2626),
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  int _getColumnFlex(String columnName) {
    switch (columnName) {
      case 'Name':
        return 3;
      case 'Phone':
        return 3;
      case 'Location':
        return 4;
      case 'Region':
        return 2;
      case 'Status':
        return 2;
      case 'Created At':
        return 4;
      case 'Action':
        return 2;
      default:
        return 2;
    }
  }
}
