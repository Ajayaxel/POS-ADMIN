import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pos/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:pos/features/auth/presentation/bloc/auth_state.dart';
import 'package:pos/features/seating_plan/domain/entities/seating_plan_entity.dart';
import 'package:pos/features/seating_plan/presentation/bloc/seating_plan_bloc.dart';
import 'package:pos/features/seating_plan/presentation/bloc/seating_plan_event.dart';
import 'package:pos/features/seating_plan/presentation/bloc/seating_plan_state.dart';
import 'package:pos/themes/appcolors.dart';
import 'package:pos/core/utils/widgets/app_loader.dart';
import 'package:pos/core/utils/widgets/app_toast.dart';
import 'package:pos/core/utils/widgets/delete_dialog.dart';
import 'package:pos/features/seating_plan/presentation/widgets/table_edit_dialog.dart';
import 'package:pos/features/seating_plan/presentation/widgets/zone_edit_dialog.dart';
import 'package:pos/features/seating_plan/presentation/widgets/floor_edit_dialog.dart';

class SeatingPlanScreen extends StatefulWidget {
  const SeatingPlanScreen({super.key});

  @override
  State<SeatingPlanScreen> createState() => _SeatingPlanScreenState();
}

class _SeatingPlanScreenState extends State<SeatingPlanScreen> {
  int _selectedTabIndex = 0;
  final List<String> _tabs = ['Tables', 'Merges', 'Zones', 'Floor'];

  @override
  void initState() {
    super.initState();
    _fetchData();
  }

  String? _getUniqueId() {
    final authState = context.read<AuthBloc>().state;
    if (authState is LoginSuccess) return authState.uniqueId;
    if (authState is Authenticated) return authState.uniqueId;
    if (authState is FindOrganizationSuccess) {
      return authState.organization.uniqueId;
    }
    return null;
  }

  void _fetchData() {
    final uniqueId = _getUniqueId();
    if (uniqueId != null) {
      if (_selectedTabIndex == 0) {
        context.read<SeatingPlanBloc>().add(
          GetSeatingPlanTablesRequested(uniqueId: uniqueId),
        );
      } else if (_selectedTabIndex == 1) {
        context.read<SeatingPlanBloc>().add(
          GetSeatingPlanMergesRequested(uniqueId: uniqueId),
        );
      } else if (_selectedTabIndex == 2) {
        context.read<SeatingPlanBloc>().add(
          GetSeatingPlanZonesRequested(uniqueId: uniqueId),
        );
      } else if (_selectedTabIndex == 3) {
        context.read<SeatingPlanBloc>().add(
          GetSeatingPlanFloorsRequested(uniqueId: uniqueId),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: LayoutBuilder(
        builder: (context, constraints) {
          bool isMobile = constraints.maxWidth < 768;
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(isMobile),
                const SizedBox(height: 32),
                _buildSubHeader(isMobile),
                const SizedBox(height: 24),
                Expanded(
                  child: BlocListener<SeatingPlanBloc, SeatingPlanState>(
                    listener: (context, state) {
                      if (state is SeatingPlanDeleteSuccess) {
                        AppToast.showSuccess(context, state.message);
                      } else if (state is SeatingPlanTableUpdateSuccess) {
                        AppToast.showSuccess(context, state.message);
                      } else if (state is SeatingPlanTableActionSuccess) {
                        AppToast.showSuccess(context, state.message);
                      } else if (state is SeatingPlanZoneActionSuccess) {
                        AppToast.showSuccess(context, state.message);
                      } else if (state is SeatingPlanFloorActionSuccess) {
                        AppToast.showSuccess(context, state.message);
                      } else if (state is SeatingPlanError) {
                        AppToast.showError(context, state.message);
                      }
                    },
                    child: BlocBuilder<SeatingPlanBloc, SeatingPlanState>(
                      buildWhen: (previous, current) =>
                          current is SeatingPlanLoading ||
                          current is SeatingPlanTablesLoaded ||
                          current is SeatingPlanMergesLoaded ||
                          current is SeatingPlanZonesLoaded ||
                          current is SeatingPlanFloorsLoaded ||
                          current is SeatingPlanError ||
                          current is SeatingPlanInitial,
                      builder: (context, state) {
                        if (state is SeatingPlanLoading) {
                          return const Center(child: AppLoader());
                        } else if (state is SeatingPlanTablesLoaded) {
                          return _buildSeatingTable(
                            constraints.maxWidth,
                            state.tables,
                          );
                        } else if (state is SeatingPlanMergesLoaded) {
                          return _buildMergesTable(state.merges);
                        } else if (state is SeatingPlanZonesLoaded) {
                          return _buildZonesTable(state.zones);
                        } else if (state is SeatingPlanFloorsLoaded) {
                          return _buildFloorsTable(state.floors);
                        } else if (state is SeatingPlanError) {
                          return Center(
                            child: Text(
                              state.message,
                              style: GoogleFonts.lato(color: Colors.red),
                            ),
                          );
                        }
                        return Center(
                          child: Text(
                            _selectedTabIndex == 1
                                ? 'No merges found'
                                : _selectedTabIndex == 2
                                ? 'No zones found'
                                : _selectedTabIndex == 3
                                ? 'No floors found'
                                : 'No tables found',
                            style: GoogleFonts.lato(color: Colors.grey),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeader(bool isMobile) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Seating Plan',
          style: GoogleFonts.lato(
            fontSize: 28,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        Row(
          children: [
            Container(
              width: isMobile ? 180 : 320,
              height: 48,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: const Color(0xFFF7F7F7),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(Icons.search, color: Color(0xFF8C8C8C), size: 22),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Search',
                        hintStyle: GoogleFonts.lato(
                          color: const Color(0xFFBFBFBF),
                          fontSize: 16,
                        ),
                        border: InputBorder.none,
                        isDense: true,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Container(
              height: 48,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: const Color(0xFFF7F7F7),
                borderRadius: BorderRadius.circular(8),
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
                    size: 20,
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSubHeader(bool isMobile) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF7F7F7),
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.all(4),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: List.generate(_tabs.length, (index) {
              bool isSelected = _selectedTabIndex == index;
              return GestureDetector(
                onTap: () {
                  setState(() => _selectedTabIndex = index);
                  _fetchData();
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected ? Colors.white : Colors.transparent,
                    borderRadius: BorderRadius.circular(6),
                    border: isSelected
                        ? Border.all(color: AppColors.redColor, width: 1)
                        : null,
                  ),
                  child: Text(
                    _tabs[index],
                    style: GoogleFonts.lato(
                      color: isSelected
                          ? AppColors.redColor
                          : const Color(0xFF8C8C8C),
                      fontWeight: isSelected
                          ? FontWeight.w600
                          : FontWeight.w500,
                      fontSize: 16,
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
        if (_selectedTabIndex == 0)
          ElevatedButton(
            onPressed: () {
              final uniqueId = _getUniqueId();
              if (uniqueId != null) {
                TableEditDialog.show(context, uniqueId: uniqueId);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.redColor,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              elevation: 0,
            ),
            child: Text(
              '+ Create Table',
              style: GoogleFonts.lato(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        if (_selectedTabIndex == 2)
          ElevatedButton(
            onPressed: () {
              final uniqueId = _getUniqueId();
              if (uniqueId != null) {
                ZoneEditDialog.show(context, uniqueId: uniqueId);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.redColor,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              elevation: 0,
            ),
            child: Text(
              '+ Create Zone',
              style: GoogleFonts.lato(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        if (_selectedTabIndex == 3)
          ElevatedButton(
            onPressed: () {
              final uniqueId = _getUniqueId();
              if (uniqueId != null) {
                FloorEditDialog.show(context, uniqueId: uniqueId);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.redColor,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              elevation: 0,
            ),
            child: Text(
              '+ Create Floor',
              style: GoogleFonts.lato(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildSeatingTable(double width, List<SeatingPlanTableEntity> tables) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
          decoration: const BoxDecoration(
            color: Color(0xFFF7F7F7),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(8),
              topRight: Radius.circular(8),
            ),
          ),
          child: Row(
            children: [
              Expanded(flex: 2, child: _buildHeaderText('Table')),
              Expanded(flex: 2, child: _buildHeaderText('Branch')),
              Expanded(flex: 2, child: _buildHeaderText('Floor')),
              Expanded(flex: 2, child: _buildHeaderText('Zone')),
              Expanded(flex: 1, child: _buildHeaderText('Capacity')),
              Expanded(flex: 2, child: _buildHeaderText('Status')),
              Expanded(flex: 3, child: _buildHeaderText('QR Code')),
              Expanded(flex: 3, child: _buildHeaderText('Updated At')),
              Expanded(flex: 2, child: _buildHeaderText('Action')),
            ],
          ),
        ),
        Expanded(
          child: tables.isEmpty
              ? Center(
                  child: Text(
                    'No tables found',
                    style: GoogleFonts.lato(color: Colors.grey, fontSize: 16),
                  ),
                )
              : ListView.builder(
                  itemCount: tables.length,
                  itemBuilder: (context, index) {
                    return _buildDataRow(tables[index]);
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildMergesTable(List<SeatingPlanMergeEntity> merges) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
          decoration: const BoxDecoration(
            color: Color(0xFFF7F7F7),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(8),
              topRight: Radius.circular(8),
            ),
          ),
          child: Row(
            children: [
              Expanded(flex: 2, child: _buildHeaderText('Branch')),
              Expanded(flex: 2, child: _buildHeaderText('Created By')),
              Expanded(flex: 2, child: _buildHeaderText('Closed By')),
              Expanded(flex: 3, child: _buildHeaderText('Members')),
              Expanded(flex: 2, child: _buildHeaderText('Capacity')),
              Expanded(flex: 3, child: _buildHeaderText('Created At')),
              Expanded(flex: 3, child: _buildHeaderText('Closed At')),
              Expanded(flex: 2, child: _buildHeaderText('Action')),
            ],
          ),
        ),
        Expanded(
          child: merges.isEmpty
              ? Center(
                  child: Text(
                    'No merges found',
                    style: GoogleFonts.lato(color: Colors.grey, fontSize: 16),
                  ),
                )
              : ListView.builder(
                  itemCount: merges.length,
                  itemBuilder: (context, index) {
                    return _buildMergeRow(merges[index]);
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildZonesTable(List<SeatingPlanZoneEntity> zones) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
          decoration: const BoxDecoration(
            color: Color(0xFFF7F7F7),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(8),
              topRight: Radius.circular(8),
            ),
          ),
          child: Row(
            children: [
              Expanded(flex: 3, child: _buildHeaderText('Name')),
              Expanded(flex: 2, child: _buildHeaderText('Branch')),
              Expanded(flex: 2, child: _buildHeaderText('Floor')),
              Expanded(flex: 2, child: _buildHeaderText('Activation')),
              Expanded(flex: 3, child: _buildHeaderText('Created At')),
              Expanded(flex: 3, child: _buildHeaderText('Updated At')),
              Expanded(flex: 2, child: _buildHeaderText('Action')),
            ],
          ),
        ),
        Expanded(
          child: zones.isEmpty
              ? Center(
                  child: Text(
                    'No zones found',
                    style: GoogleFonts.lato(color: Colors.grey, fontSize: 16),
                  ),
                )
              : ListView.builder(
                  itemCount: zones.length,
                  itemBuilder: (context, index) {
                    return _buildZoneRow(zones[index]);
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildFloorsTable(List<SeatingPlanFloorEntity> floors) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
          decoration: const BoxDecoration(
            color: Color(0xFFF7F7F7),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(8),
              topRight: Radius.circular(8),
            ),
          ),
          child: Row(
            children: [
              Expanded(flex: 3, child: _buildHeaderText('Name')),
              Expanded(flex: 2, child: _buildHeaderText('Branch')),
              Expanded(flex: 2, child: _buildHeaderText('Activation')),
              Expanded(flex: 3, child: _buildHeaderText('Created At')),
              Expanded(flex: 3, child: _buildHeaderText('Updated At')),
              Expanded(flex: 2, child: _buildHeaderText('Action')),
            ],
          ),
        ),
        Expanded(
          child: floors.isEmpty
              ? Center(
                  child: Text(
                    'No floors found',
                    style: GoogleFonts.lato(color: Colors.grey, fontSize: 16),
                  ),
                )
              : ListView.builder(
                  itemCount: floors.length,
                  itemBuilder: (context, index) {
                    return _buildFloorRow(floors[index]);
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildFloorRow(SeatingPlanFloorEntity floor) {
    bool isActive = floor.isActive ?? false;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFF0F0F0))),
      ),
      child: Row(
        children: [
          Expanded(flex: 3, child: _buildRowText(floor.name)),
          Expanded(flex: 2, child: _buildRowText(floor.branch?.name ?? '-')),
          Expanded(
            flex: 2,
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: isActive
                        ? Colors.green.withOpacity(0.1)
                        : const Color(0xFFFFB4B4).withOpacity(0.3),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    isActive ? 'Active' : 'Inactive',
                    style: GoogleFonts.lato(
                      color: isActive ? Colors.green : AppColors.redColor,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(flex: 3, child: _buildDateTimeText(floor.createdAt ?? '-')),
          Expanded(flex: 3, child: _buildDateTimeText(floor.updatedAt ?? '-')),
          Expanded(
            flex: 2,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                GestureDetector(
                  onTap: () {
                    final uniqueId = _getUniqueId();
                    if (uniqueId != null) {
                      FloorEditDialog.show(
                        context,
                        uniqueId: uniqueId,
                        floor: floor,
                      );
                    }
                  },
                  child: Icon(
                    Icons.edit_note_rounded,
                    color: Colors.blue[600],
                    size: 28,
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () => DeleteDialog.show(
                    context,
                    title: 'Delete Floor',
                    content:
                        'Are you sure you want to delete "${floor.name}"? This action cannot be undone.',
                    onConfirm: () {
                      final uniqueId = _getUniqueId();
                      if (uniqueId != null) {
                        context.read<SeatingPlanBloc>().add(
                          DeleteSeatingPlanFloorRequested(
                            uniqueId: uniqueId,
                            floorId: floor.id,
                          ),
                        );
                      }
                    },
                  ),
                  child: const Icon(
                    Icons.delete_outline_rounded,
                    color: Color(0xFFE12601),
                    size: 24,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildZoneRow(SeatingPlanZoneEntity zone) {
    bool isActive = zone.isActive ?? false;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFF0F0F0))),
      ),
      child: Row(
        children: [
          Expanded(flex: 3, child: _buildRowText(zone.name)),
          Expanded(flex: 2, child: _buildRowText(zone.branch?.name ?? '-')),
          Expanded(flex: 2, child: _buildRowText(zone.floor?.name ?? '-')),
          Expanded(
            flex: 2,
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: isActive
                        ? Colors.green.withOpacity(0.1)
                        : const Color(0xFFFFB4B4).withOpacity(0.3),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    isActive ? 'Active' : 'Inactive',
                    style: GoogleFonts.lato(
                      color: isActive ? Colors.green : AppColors.redColor,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(flex: 3, child: _buildDateTimeText(zone.createdAt ?? '-')),
          Expanded(flex: 3, child: _buildDateTimeText(zone.updatedAt ?? '-')),
          Expanded(
            flex: 2,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                GestureDetector(
                  onTap: () {
                    final uniqueId = _getUniqueId();
                    if (uniqueId != null) {
                      ZoneEditDialog.show(
                        context,
                        uniqueId: uniqueId,
                        zone: zone,
                      );
                    }
                  },
                  child: Icon(
                    Icons.edit_note_rounded,
                    color: Colors.blue[600],
                    size: 28,
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () => DeleteDialog.show(
                    context,
                    title: 'Delete Zone',
                    content:
                        'Are you sure you want to delete "${zone.name}"? This action cannot be undone.',
                    onConfirm: () {
                      final uniqueId = _getUniqueId();
                      if (uniqueId != null) {
                        context.read<SeatingPlanBloc>().add(
                          DeleteSeatingPlanZoneRequested(
                            uniqueId: uniqueId,
                            zoneId: zone.id,
                          ),
                        );
                      }
                    },
                  ),
                  child: const Icon(
                    Icons.delete_outline_rounded,
                    color: Color(0xFFE12601),
                    size: 24,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMergeRow(SeatingPlanMergeEntity merge) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFF0F0F0))),
      ),
      child: Row(
        children: [
          Expanded(flex: 2, child: _buildRowText(merge.branch)),
          Expanded(flex: 2, child: _buildRowText(merge.createdBy)),
          Expanded(flex: 2, child: _buildRowText(merge.closedBy)),
          Expanded(
            flex: 3,
            child: Row(
              children: merge.members.map((member) {
                return Padding(
                  padding: const EdgeInsets.only(right: 6.0),
                  child: _buildMemberChip(
                    member,
                    const Color(0xFFFFE7BA),
                    const Color(0xFFD48806),
                  ),
                );
              }).toList(),
            ),
          ),
          Expanded(
            flex: 2,
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFB4B4).withOpacity(0.3),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    merge.status,
                    style: GoogleFonts.lato(
                      color: AppColors.redColor,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(flex: 3, child: _buildDateTimeText(merge.createdAt)),
          Expanded(flex: 3, child: _buildDateTimeText(merge.closedAt)),
          Expanded(
            flex: 2,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.edit_note_rounded,
                  color: Colors.blue[600],
                  size: 28,
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () => DeleteDialog.show(
                    context,
                    title: 'Delete Merge',
                    content:
                        'Are you sure you want to delete this merge? This action cannot be undone.',
                    onConfirm: () {
                      final uniqueId = _getUniqueId();
                      if (uniqueId != null) {
                        context.read<SeatingPlanBloc>().add(
                          DeleteSeatingPlanMergeRequested(
                            uniqueId: uniqueId,
                            mergeId: merge.id,
                          ),
                        );
                      }
                    },
                  ),
                  child: const Icon(
                    Icons.delete_outline_rounded,
                    color: Color(0xFFE12601),
                    size: 24,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDateTimeText(String dateTime) {
    final parts = dateTime.split(' ');
    if (parts.length < 3) return _buildRowText(dateTime);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          parts[0],
          style: GoogleFonts.lato(
            color: const Color(0xFF8C8C8C),
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        Text(
          '${parts[1]} ${parts[2]}',
          style: GoogleFonts.lato(
            color: const Color(0xFFBFBFBF),
            fontSize: 12,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }

  Widget _buildMemberChip(String text, Color bgColor, Color textColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        text,
        style: GoogleFonts.lato(
          color: textColor,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildHeaderText(String text) {
    return Text(
      text,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: GoogleFonts.lato(
        color: Colors.black,
        fontWeight: FontWeight.bold,
        fontSize: 15,
      ),
    );
  }

  Widget _buildDataRow(SeatingPlanTableEntity table) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFF0F0F0))),
      ),
      child: Row(
        children: [
          Expanded(flex: 2, child: _buildRowText(table.name)),
          Expanded(flex: 2, child: _buildRowText(table.branch?.name ?? '-')),
          Expanded(flex: 2, child: _buildRowText(table.floor?.name ?? '-')),
          Expanded(flex: 2, child: _buildRowText(table.zone?.name ?? '-')),
          Expanded(flex: 1, child: _buildRowText(table.capacity ?? '-')),
          Expanded(
            flex: 3,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: table.status.toLowerCase() == 'occupied'
                        ? const Color(0xFFFFB4B4).withOpacity(0.3)
                        : Colors.green.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      table.status.toUpperCase(),
                      style: GoogleFonts.lato(
                        color: table.status.toLowerCase() == 'occupied'
                            ? AppColors.redColor
                            : Colors.green,
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 4,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF8C8C8C),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    'View Qr Code',
                    style: GoogleFonts.lato(
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(flex: 4, child: _buildRowText(table.updatedAt ?? '-')),
          Expanded(
            flex: 2,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                GestureDetector(
                  onTap: () {
                    final uniqueId = _getUniqueId();
                    if (uniqueId != null) {
                      TableEditDialog.show(
                        context,
                        uniqueId: uniqueId,
                        table: table,
                      );
                    }
                  },
                  child: Icon(
                    Icons.edit_note_rounded,
                    color: Colors.blue[600],
                    size: 26,
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () => DeleteDialog.show(
                    context,
                    title: 'Delete Table',
                    content:
                        'Are you sure you want to delete "${table.name}"? This action cannot be undone.',
                    onConfirm: () {
                      final uniqueId = _getUniqueId();
                      if (uniqueId != null) {
                        context.read<SeatingPlanBloc>().add(
                          DeleteSeatingPlanTableRequested(
                            uniqueId: uniqueId,
                            tableId: table.id,
                          ),
                        );
                      }
                    },
                  ),
                  child: const Icon(
                    Icons.delete_outline_rounded,
                    color: Color(0xFFE12601),
                    size: 22,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRowText(String text) {
    return Text(
      text,
      style: GoogleFonts.lato(
        color: const Color(0xFF8C8C8C),
        fontSize: 15,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}
