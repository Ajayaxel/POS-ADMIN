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
                      if (state.status == SeatingPlanStatus.actionSuccess &&
                          state.message != null) {
                        AppToast.showSuccess(context, state.message!);
                      } else if (state.status == SeatingPlanStatus.error &&
                          state.message != null) {
                        AppToast.showError(context, state.message!);
                      }
                    },
                    child: BlocBuilder<SeatingPlanBloc, SeatingPlanState>(
                      builder: (context, state) {
                        if (state.status == SeatingPlanStatus.loading &&
                            state.tables.isEmpty &&
                            state.merges.isEmpty &&
                            state.zones.isEmpty &&
                            state.floors.isEmpty) {
                          return const Center(child: AppLoader());
                        }

                        if (_selectedTabIndex == 0) {
                          return _buildSeatingTable(
                            constraints.maxWidth,
                            state.tables,
                            state.formData,
                          );
                        } else if (_selectedTabIndex == 1) {
                          return _buildMergesTable(state.merges);
                        } else if (_selectedTabIndex == 2) {
                          return _buildZonesTable(state.zones);
                        } else if (_selectedTabIndex == 3) {
                          return _buildFloorsTable(state.floors);
                        }

                        if (state.status == SeatingPlanStatus.error) {
                          return Center(
                            child: Text(
                              state.message ?? 'An error occurred',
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
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        Row(
          children: [
            Container(
              width: isMobile ? 180 : 350,
              height: 44,
              decoration: BoxDecoration(
                color: const Color(0xFFF7F7F7),
                borderRadius: BorderRadius.circular(8),
              ),
              child: TextField(
                decoration: InputDecoration(
                  prefixIcon: const Icon(
                    Icons.search,
                    color: Color(0xFF8C8C8C),
                    size: 20,
                  ),
                  hintText: 'Search',
                  hintStyle: GoogleFonts.lato(
                    color: const Color(0xFFBFBFBF),
                    fontSize: 15,
                  ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 10),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Container(
              height: 44,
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
                      color: Colors.black87,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(
                    Icons.keyboard_arrow_down,
                    color: Colors.black45,
                    size: 18,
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
                    horizontal: 36,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected ? Colors.white : Colors.transparent,
                    borderRadius: BorderRadius.circular(6),
                    border: isSelected
                        ? Border.all(color: AppColors.redColor, width: 1.5)
                        : null,
                  ),
                  child: Text(
                    _tabs[index],
                    style: GoogleFonts.lato(
                      color: isSelected
                          ? AppColors.redColor
                          : const Color(0xFF8C8C8C),
                      fontWeight: isSelected
                          ? FontWeight.bold
                          : FontWeight.w500,
                      fontSize: 16,
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
        if (_selectedTabIndex != 1)
          ElevatedButton(
            onPressed: () {
              final uniqueId = _getUniqueId();
              if (uniqueId == null) return;
              if (_selectedTabIndex == 0) {
                TableEditDialog.show(context, uniqueId: uniqueId);
              } else if (_selectedTabIndex == 2) {
                ZoneEditDialog.show(context, uniqueId: uniqueId);
              } else if (_selectedTabIndex == 3) {
                FloorEditDialog.show(context, uniqueId: uniqueId);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.redColor,
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 18),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              elevation: 0,
            ),
            child: Text(
              _selectedTabIndex == 0
                  ? '+ Create Table'
                  : _selectedTabIndex == 2
                  ? '+ Create Zone'
                  : _selectedTabIndex == 3
                  ? '+ Create Floor'
                  : '+ Create',
              style: GoogleFonts.lato(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildSeatingTable(
    double width,
    List<SeatingPlanTableEntity> tables,
    SeatingPlanTableFormDataEntity? formData,
  ) {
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
              Expanded(flex: 15, child: _buildHeaderText('Table')),
              Expanded(flex: 20, child: _buildHeaderText('Branch')),
              Expanded(flex: 20, child: _buildHeaderText('Floor')),
              Expanded(flex: 25, child: _buildHeaderText('Zone')),
              Expanded(flex: 15, child: _buildHeaderText('Capacity')),
              Expanded(flex: 20, child: _buildHeaderText('Status')),
              Expanded(flex: 35, child: _buildHeaderText('QR Code')),
              Expanded(flex: 45, child: _buildHeaderText('Updated At')),
              Expanded(flex: 30, child: _buildHeaderText('Action')),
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
                    return _buildDataRow(tables[index], formData);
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
              Expanded(flex: 4, child: _buildHeaderText('Members')),
              Expanded(flex: 2, child: _buildHeaderText('Status')),
              Expanded(flex: 3, child: _buildHeaderText('Created At')),
              Expanded(flex: 3, child: _buildHeaderText('Closed At')),
              Expanded(flex: 3, child: _buildHeaderText('Action')),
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
              Expanded(flex: 3, child: _buildHeaderText('Zone')),
              Expanded(flex: 3, child: _buildHeaderText('Branch')),
              Expanded(flex: 3, child: _buildHeaderText('Floor')),
              Expanded(flex: 2, child: _buildHeaderText('Status')),
              Expanded(flex: 3, child: _buildHeaderText('Created At')),
              Expanded(flex: 3, child: _buildHeaderText('Updated At')),
              Expanded(flex: 3, child: _buildHeaderText('Action')),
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
              Expanded(flex: 3, child: _buildHeaderText('Floor')),
              Expanded(flex: 3, child: _buildHeaderText('Branch')),
              Expanded(flex: 2, child: _buildHeaderText('Status')),
              Expanded(flex: 3, child: _buildHeaderText('Created At')),
              Expanded(flex: 3, child: _buildHeaderText('Updated At')),
              Expanded(flex: 3, child: _buildHeaderText('Action')),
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
          Expanded(flex: 3, child: _buildRowText(floor.branch?.name ?? '-')),
          Expanded(
            flex: 2,
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: isActive
                        ? const Color(0xFFF6FFED)
                        : const Color(0xFFFFE7E7),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    isActive ? 'Active' : 'Inactive',
                    style: GoogleFonts.lato(
                      color: isActive
                          ? const Color(0xFF52C41A)
                          : const Color(0xFFF5222D),
                      fontWeight: FontWeight.bold,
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
            flex: 3,
            child: Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  padding: const EdgeInsets.all(6),
                  child: Icon(
                    Icons.edit_square,
                    color: Colors.blue[600],
                    size: 20,
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () => DeleteDialog.show(
                    context,
                    title: 'Delete Floor',
                    content: 'Are you sure you want to delete "${floor.name}"?',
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
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.redColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    padding: const EdgeInsets.all(6),
                    child: const Icon(
                      Icons.delete,
                      color: Color(0xFFE12601),
                      size: 20,
                    ),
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
          Expanded(flex: 3, child: _buildRowText(zone.branch?.name ?? '-')),
          Expanded(flex: 3, child: _buildRowText(zone.floor?.name ?? '-')),
          Expanded(
            flex: 2,
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: isActive
                        ? const Color(0xFFF6FFED)
                        : const Color(0xFFFFE7E7),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    isActive ? 'Active' : 'Inactive',
                    style: GoogleFonts.lato(
                      color: isActive
                          ? const Color(0xFF52C41A)
                          : const Color(0xFFF5222D),
                      fontWeight: FontWeight.bold,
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
            flex: 3,
            child: Row(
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
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.blue.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    padding: const EdgeInsets.all(6),
                    child: Icon(
                      Icons.edit_square,
                      color: Colors.blue[600],
                      size: 20,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () => DeleteDialog.show(
                    context,
                    title: 'Delete Zone',
                    content: 'Are you sure you want to delete "${zone.name}"?',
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
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.redColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    padding: const EdgeInsets.all(6),
                    child: const Icon(
                      Icons.delete,
                      color: Color(0xFFE12601),
                      size: 20,
                    ),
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
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(merge.members.length, (i) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 6.0),
                    child: _buildMemberChip(
                      merge.members[i],
                      i % 2 == 0
                          ? const Color(0xFFFFE7BA)
                          : const Color(0xFFF0F0F0),
                      i % 2 == 0
                          ? const Color(0xFFD48806)
                          : const Color(0xFF8C8C8C),
                    ),
                  );
                }),
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFE7E7),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    merge.status,
                    style: GoogleFonts.lato(
                      color: const Color(0xFFF5222D),
                      fontSize: 12,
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
            flex: 3,
            child: Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  padding: const EdgeInsets.all(6),
                  child: Icon(
                    Icons.edit_square,
                    color: Colors.blue[600],
                    size: 20,
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () => DeleteDialog.show(
                    context,
                    title: 'Delete Merge',
                    content: 'Are you sure you want to delete this merge?',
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
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.redColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    padding: const EdgeInsets.all(6),
                    child: const Icon(
                      Icons.delete,
                      color: Color(0xFFE12601),
                      size: 20,
                    ),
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
    if (dateTime == '-') return _buildRowText(dateTime);
    // Format: "10 Apr 2026, 05:55 AM"
    final commaIndex = dateTime.indexOf(',');
    if (commaIndex == -1) return _buildRowText(dateTime);

    final datePart = dateTime.substring(0, commaIndex).trim();
    final timePart = dateTime.substring(commaIndex + 1).trim();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          datePart,
          style: GoogleFonts.lato(
            color: const Color(0xFF8C8C8C),
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
        Text(
          timePart,
          style: GoogleFonts.lato(
            color: const Color(0xFFBFBFBF),
            fontSize: 11,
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

  Widget _buildDataRow(
    SeatingPlanTableEntity table,
    SeatingPlanTableFormDataEntity? formData,
  ) {
    String status = table.status.toLowerCase();
    Color statusBg = status == 'occupied'
        ? const Color(0xFFFFE7E7)
        : status == 'cleaning'
        ? const Color(0xFFE6F7FF)
        : const Color(0xFFF6FFED);
    Color statusText = status == 'occupied'
        ? const Color(0xFFF5222D)
        : status == 'cleaning'
        ? const Color(0xFF1890FF)
        : const Color(0xFF52C41A);

    // Initial fallbacks from the entity itself
    String branchName = table.branch?.name ?? table.zone?.branch?.name ?? '-';
    String floorName = table.floor?.name ?? table.zone?.floor?.name ?? '-';

    // If still missing and we have formData, perform lookup by IDs
    if (formData != null) {
      if (branchName == '-') {
        final bId = table.branchId ?? table.zone?.branchId;
        if (bId != null) {
          try {
            branchName = formData.branches.firstWhere((b) => b.id == bId).name;
          } catch (_) {}
        }
      }

      if (floorName == '-') {
        final fId = table.floorId ?? table.zone?.floorId;
        if (fId != null) {
          try {
            // Search all floors in all branches
            for (var branch in formData.branches) {
              final floor = branch.floors.where((f) => f.id == fId);
              if (floor.isNotEmpty) {
                floorName = floor.first.name;
                break;
              }
            }
          } catch (_) {}
        }
      }
    }

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFF0F0F0))),
      ),
      child: Row(
        children: [
          Expanded(flex: 15, child: _buildRowText(table.name)),
          Expanded(flex: 20, child: _buildRowText(branchName)),
          Expanded(flex: 20, child: _buildRowText(floorName)),
          Expanded(flex: 25, child: _buildRowText(table.zone?.name ?? '-')),
          Expanded(flex: 15, child: _buildRowText(table.capacity ?? '-')),
          Expanded(
            flex: 20,
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: statusBg,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    table.status[0].toUpperCase() +
                        table.status.substring(1).toLowerCase(),
                    style: GoogleFonts.lato(
                      color: statusText,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 35,
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF8C8C8C),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    'View Qr Code',
                    style: GoogleFonts.lato(
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(flex: 45, child: _buildDateTimeText(table.updatedAt ?? '-')),
          Expanded(
            flex: 30,
            child: Row(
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
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.blue.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    padding: const EdgeInsets.all(6),
                    child: Icon(
                      Icons.edit_square,
                      color: Colors.blue[600],
                      size: 20,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () => DeleteDialog.show(
                    context,
                    title: 'Delete Table',
                    content: 'Are you sure you want to delete "${table.name}"?',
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
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.redColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    padding: const EdgeInsets.all(6),
                    child: const Icon(
                      Icons.delete,
                      color: Color(0xFFE12601),
                      size: 20,
                    ),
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
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: GoogleFonts.lato(
        color: const Color(0xFF8C8C8C),
        fontSize: 15,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}
