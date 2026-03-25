import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../domain/entities/session_entity.dart';
import '../bloc/pos_bloc.dart';
import '../bloc/pos_event.dart';
import '../bloc/pos_state.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_state.dart';
import '../../../../core/utils/widgets/app_loader.dart';
import 'close_session_dialog.dart';
import 'session_details_modal.dart';

class SessionsTabView extends StatefulWidget {
  const SessionsTabView({super.key});

  @override
  State<SessionsTabView> createState() => _SessionsTabViewState();
}

class _SessionsTabViewState extends State<SessionsTabView> {
  @override
  void initState() {
    super.initState();
    final authState = context.read<AuthBloc>().state;
    final posState = context.read<PosBloc>().state;

    if (authState is Authenticated) {
      if (posState is! SessionsLoaded) {
        context.read<PosBloc>().add(GetSessions(authState.uniqueId));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PosBloc, PosState>(
      buildWhen: (previous, current) {
        return current is PosLoading ||
            current is SessionsLoaded ||
            current is PosError;
      },
      builder: (context, state) {
        if (state is PosLoading) {
          return const AppLoader();
        } else if (state is SessionsLoaded) {
          return _buildTable(state.sessions);
        } else if (state is PosError) {
          return Center(child: Text(state.message));
        }
        return const Center(child: Text('No data found'));
      },
    );
  }

  Widget _buildTable(List<SessionEntity> sessions) {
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
              _buildHeaderCell('Counter', flex: 2),
              _buildHeaderCell('Branch', flex: 2),
              _buildHeaderCell('Opened By', flex: 2),
              _buildHeaderCell('Closed By', flex: 2),
              _buildHeaderCell('Status', flex: 2),
              _buildHeaderCell('Opened At', flex: 3),
              _buildHeaderCell('Closed At', flex: 3),
              _buildHeaderCell('Action', flex: 2, isLast: true),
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
              itemCount: sessions.length,
              itemBuilder: (context, index) {
                final session = sessions[index];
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
                      _buildCell(session.counter, flex: 2),
                      _buildCell(session.branch, flex: 2),
                      _buildCell(session.openedBy, flex: 2),
                      _buildCell(session.closedBy, flex: 2),
                      _buildStatusCell(session.status, flex: 2),
                      _buildCell(session.openedAt, flex: 3),
                      _buildCell(session.closedAt, flex: 3),
                      _buildActionCell(session, flex: 2),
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
        value.isEmpty ? '-' : value,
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
              color: status.toLowerCase() == 'opened'
                  ? const Color(0xFFbbf7d0) // Light green
                  : const Color(0xFFbfdbfe), // Light blue
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              status,
              style: GoogleFonts.lato(
                color: status.toLowerCase() == 'opened'
                    ? const Color(0xFF22c55e) // Green
                    : const Color(0xFF3b82f6), // Blue
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionCell(SessionEntity session, {required int flex}) {
    return Expanded(
      flex: flex,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              constraints: const BoxConstraints(),
              padding: EdgeInsets.zero,
              icon: const Icon(
                Icons.remove_red_eye,
                color: Color(0xFF3b82f6),
                size: 20,
              ),
              onPressed: () {
                SessionDetailsModal.show(context, session.id);
              },
            ),
            const SizedBox(width: 8),
            IconButton(
              constraints: const BoxConstraints(),
              padding: EdgeInsets.zero,
              icon: const Icon(
                Icons.exit_to_app,
                color: Color(0xFFef4444),
                size: 20,
              ),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) =>
                      CloseSessionDialog(sessionId: session.id),
                ).then((_) {
                  final authState = context.read<AuthBloc>().state;
                  if (authState is Authenticated) {
                    context.read<PosBloc>().add(
                      GetSessions(authState.uniqueId),
                    );
                  }
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
