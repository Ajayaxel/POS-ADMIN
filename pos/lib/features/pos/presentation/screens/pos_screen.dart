import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../themes/appcolors.dart';
import '../widgets/register_tab_view.dart';
import '../widgets/register_form_dialog.dart';
import '../widgets/sessions_tab_view.dart';
import '../widgets/create_session_dialog.dart';
import '../widgets/cash_movement_tab_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pos/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:pos/features/auth/presentation/bloc/auth_state.dart';
import 'package:pos/features/pos/presentation/bloc/pos_bloc.dart';
import 'package:pos/features/pos/presentation/bloc/pos_event.dart';

class PosScreen extends StatefulWidget {
  const PosScreen({super.key});

  @override
  State<PosScreen> createState() => _PosScreenState();
}

class _PosScreenState extends State<PosScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'POS',
                style: GoogleFonts.lato(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Row(
                children: [
                  Container(
                    width: 300,
                    height: 40,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5F6FA),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: TextField(
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.search, color: Colors.grey[400]),
                        hintText: 'Search',
                        hintStyle: GoogleFonts.lato(color: Colors.grey[400]),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 10,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Container(
                    height: 40,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5F6FA),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Filter: All',
                          style: GoogleFonts.lato(color: Colors.grey[600]),
                        ),
                        const SizedBox(width: 8),
                        const Icon(Icons.keyboard_arrow_down, size: 20),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                height: 48,
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F6FA),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: TabBar(
                  controller: _tabController,
                  isScrollable: true,
                  tabAlignment: TabAlignment.start,
                  indicator: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: AppColors.redColor, width: 1),
                  ),
                  indicatorSize: TabBarIndicatorSize.tab,
                  labelColor: AppColors.redColor,
                  unselectedLabelColor: Colors.grey[500],
                  labelStyle: GoogleFonts.lato(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                  unselectedLabelStyle: GoogleFonts.lato(
                    fontWeight: FontWeight.normal,
                    fontSize: 14,
                  ),
                  dividerColor: Colors.transparent,
                  tabs: const [
                    Tab(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: Text('Register'),
                      ),
                    ),
                    Tab(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: Text('Sessions'),
                      ),
                    ),
                    Tab(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: Text('Cash Movement'),
                      ),
                    ),
                  ],
                ),
              ),
              AnimatedBuilder(
                animation: _tabController,
                builder: (context, child) {
                  final isSessionTab = _tabController.index == 1;
                  // If it's the third tab, maybe we hide it, but for now we'll just check if it's the first or second.
                  if (_tabController.index == 2) {
                    return const SizedBox.shrink(); // hide button on Cash Movement for now
                  }
                  return ElevatedButton.icon(
                    onPressed: () {
                      if (isSessionTab) {
                        showDialog(
                          context: context,
                          builder: (context) => const CreateSessionDialog(),
                        ).then((_) {
                          final authState = context.read<AuthBloc>().state;
                          if (authState is Authenticated) {
                            context.read<PosBloc>().add(
                              GetSessions(authState.uniqueId),
                            );
                          }
                        });
                      } else {
                        showDialog(
                          context: context,
                          builder: (context) => const RegisterFormDialog(),
                        ).then((_) {
                          final authState = context.read<AuthBloc>().state;
                          if (authState is Authenticated) {
                            context.read<PosBloc>().add(
                              GetRegisters(authState.uniqueId),
                            );
                          }
                        });
                      }
                    },
                    icon: const Icon(Icons.add, color: Colors.white, size: 20),
                    label: Text(
                      isSessionTab ? 'Create Session' : 'Create Register',
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.redColor,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 14,
                      ),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 24),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                const RegisterTabView(),
                const SessionsTabView(),
                const CashMovementTabView(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
}
