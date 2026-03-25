import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pos/core/utils/widgets/app_loader.dart';
import 'package:pos/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:pos/features/auth/presentation/bloc/auth_state.dart';
import 'package:pos/features/pos/domain/entities/session_detail_entity.dart';
import 'package:pos/features/pos/presentation/bloc/pos_bloc.dart';
import 'package:pos/features/pos/presentation/bloc/pos_event.dart';
import 'package:pos/features/pos/presentation/bloc/pos_state.dart';

class SessionDetailsModal extends StatefulWidget {
  final int sessionId;

  const SessionDetailsModal({super.key, required this.sessionId});

  static void show(BuildContext context, int sessionId) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: '',
      barrierColor: Colors.black54,
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (context, anim1, anim2) => SessionDetailsModal(sessionId: sessionId),
      transitionBuilder: (context, anim1, anim2, child) {
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(1, 0),
            end: Offset.zero,
          ).animate(anim1),
          child: child,
        );
      },
    );
  }

  @override
  State<SessionDetailsModal> createState() => _SessionDetailsModalState();
}

class _SessionDetailsModalState extends State<SessionDetailsModal> {
  @override
  void initState() {
    super.initState();
    final authState = context.read<AuthBloc>().state;
    if (authState is Authenticated) {
      context.read<PosBloc>().add(GetSessionDetails(authState.uniqueId, widget.sessionId));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: Material(
        color: Colors.white,
        child: Container(
          width: MediaQuery.of(context).size.width * 0.4,
          height: double.infinity,
          padding: const EdgeInsets.all(32),
          child: BlocBuilder<PosBloc, PosState>(
            buildWhen: (previous, current) =>
                current is SessionDetailsLoaded ||
                current is PosLoading ||
                current is PosError,
            builder: (context, state) {
              if (state is PosLoading) {
                return const Center(child: AppLoader());
              } else if (state is SessionDetailsLoaded) {
                return _buildContent(state.sessionDetail);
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
                        onPressed: () {
                          final authState = context.read<AuthBloc>().state;
                          if (authState is Authenticated) {
                            context.read<PosBloc>().add(
                                  GetSessionDetails(
                                      authState.uniqueId, widget.sessionId),
                                );
                          }
                        },
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ),
      ),
    );
  }

  Widget _buildContent(SessionDetailEntity session) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Session Information',
              style: GoogleFonts.lato(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            IconButton(
              onPressed: () => Navigator.of(context).pop(),
              icon: const Icon(Icons.close, color: Colors.black),
            ),
          ],
        ),
        const SizedBox(height: 32),
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildInfoSection(session),
                const SizedBox(height: 32),
                _buildSummarySection(
                  'Cash Summary',
                  [
                    _infoItem('Opening Cash', session.cashSummary.openingCash),
                    _infoItem('Declared Cash', session.cashSummary.declaredCash),
                    _infoItem('Cash Over Short', session.cashSummary.cashOverShort),
                  ],
                ),
                const SizedBox(height: 32),
                _buildSummarySection(
                  'Payment Breakdown',
                  [
                    _infoItem('Card Sales', session.paymentBreakdown.cardSales),
                    _infoItem('Cash Sales', session.paymentBreakdown.cashSales),
                    _infoItem('Other Sales', session.paymentBreakdown.otherSales),
                  ],
                ),
                const SizedBox(height: 32),
                _buildSummarySection(
                  'Sales & Orders Summary',
                  [
                    _infoItem('Total Sales', session.salesSummary.totalSales),
                    _infoItem('Total Refunds', session.salesSummary.totalRefunds),
                    _infoItem('Orders Count', session.salesSummary.ordersCount),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInfoSection(SessionDetailEntity session) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 3,
          childAspectRatio: 1.5,
          children: [
            _infoItem('Counter', session.counter),
            _infoItem('Opened By', session.openedBy),
            _infoItem('Closed By', session.closedBy),
            _statusInfoItem('Status', session.status),
            _infoItem('Closed At', session.closedAt),
            _infoItem('Opened At', session.openedAt),
          ],
        ),
        const SizedBox(height: 24),
        _infoItem('Note', session.note ?? '-'),
      ],
    );
  }

  Widget _buildSummarySection(String title, List<Widget> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.lato(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 24),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 3,
          childAspectRatio: 1.5,
          children: items,
        ),
      ],
    );
  }

  Widget _infoItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.lato(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: GoogleFonts.lato(
            fontSize: 14,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  Widget _statusInfoItem(String label, String status) {
    final bool isOpened = status.toLowerCase() == 'opened';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.lato(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: isOpened ? const Color(0xFFbbf7d0) : const Color(0xFFbfdbfe),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            status,
            style: GoogleFonts.lato(
              color: isOpened ? const Color(0xFF22c55e) : const Color(0xFF3b82f6),
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
