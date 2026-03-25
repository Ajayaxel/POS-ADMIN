import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../themes/appcolors.dart';
import '../bloc/pos_bloc.dart';
import '../bloc/pos_event.dart';
import '../bloc/pos_state.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_state.dart';
import '../../domain/entities/cash_movement_entity.dart';

class CashMovementTabView extends StatefulWidget {
  const CashMovementTabView({super.key});

  @override
  State<CashMovementTabView> createState() => _CashMovementTabViewState();
}

class _CashMovementTabViewState extends State<CashMovementTabView> {
  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() {
    final authState = context.read<AuthBloc>().state;
    if (authState is Authenticated) {
      context.read<PosBloc>().add(GetCashMovements(authState.uniqueId));
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PosBloc, PosState>(
      buildWhen: (previous, current) =>
          current is CashMovementsLoaded ||
          current is PosLoading ||
          current is PosError,
      builder: (context, state) {
        if (state is PosLoading) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.redColor),
          );
        } else if (state is PosError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Error: ${state.message}',
                  style: GoogleFonts.lato(color: Colors.red),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: _loadData,
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        } else if (state is CashMovementsLoaded) {
          final data = state.cashMovements;
          if (data.isEmpty) {
            return Center(
              child: Text(
                'No cash movement data available.',
                style: GoogleFonts.lato(fontSize: 16, color: Colors.grey),
              ),
            );
          }
          return Column(
            children: [
              _buildHeader(),
              Expanded(
                child: ListView.builder(
                  itemCount: data.length,
                  itemBuilder: (context, index) {
                    final item = data[index];
                    return _buildRow(item);
                  },
                ),
              ),
            ],
          );
        }
        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: const BoxDecoration(
        color: Color(0xFFF5F6FA),
      ),
      child: Row(
        children: [
          _headerText('Counter', 1.5),
          _headerText('Branch', 1.5),
          _headerText('Direction', 1),
          _headerText('Reason', 1.5),
          _headerText('Balance Before', 1.5),
          _headerText('amount', 1.5),
          _headerText('Balance After', 1.5),
          _headerText('Occurred At', 2),
        ],
      ),
    );
  }

  Widget _headerText(String text, double flexRatio) {
    return Expanded(
      flex: (flexRatio * 100).toInt(),
      child: Text(
        text,
        style: GoogleFonts.lato(
          fontWeight: FontWeight.bold,
          color: Colors.black87,
          fontSize: 14,
        ),
      ),
    );
  }

  Widget _buildRow(CashMovementEntity item) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey[100]!)),
      ),
      child: Row(
        children: [
          _rowText(item.counter, 1.5),
          _rowText(item.branch, 1.5),
          Expanded(
            flex: 100,
            child: Align(
              alignment: Alignment.centerLeft,
              child: _buildBadge(item.direction),
            ),
          ),
          _rowText(item.reason, 1.5),
          _rowText(item.balanceBefore, 1.5),
          _rowText(item.amount, 1.5),
          _rowText(item.balanceAfter, 1.5),
          _rowText(item.occurredAt, 2),
        ],
      ),
    );
  }

  Widget _rowText(String text, double flexRatio) {
    return Expanded(
      flex: (flexRatio * 100).toInt(),
      child: Text(
        text,
        style: GoogleFonts.lato(
          color: Colors.grey[600],
          fontSize: 13,
        ),
      ),
    );
  }

  Widget _buildBadge(String direction) {
    final isUp = direction.toUpperCase() == 'UP';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: isUp ? const Color(0xFFD1FAE5) : const Color(0xFFFEE2E2),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        direction.toUpperCase(),
        style: GoogleFonts.lato(
          color: isUp ? const Color(0xFF059669) : const Color(0xFFDC2626),
          fontWeight: FontWeight.bold,
          fontSize: 11,
        ),
      ),
    );
  }
}
