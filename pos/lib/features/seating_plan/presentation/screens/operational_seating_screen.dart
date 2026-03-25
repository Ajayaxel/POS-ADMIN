import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pos/features/seating_plan/domain/entities/seating_plan_entity.dart';
import 'package:pos/themes/appcolors.dart';

class OperationalSeatingScreen extends StatefulWidget {
  const OperationalSeatingScreen({super.key});

  @override
  State<OperationalSeatingScreen> createState() =>
      _OperationalSeatingScreenState();
}

class _OperationalSeatingScreenState extends State<OperationalSeatingScreen> {
  final List<SeatingPlanTableEntity> _dummyTables = _getDummyTablesList();

  @override
  Widget build(BuildContext context) {
    bool isPushed = Navigator.of(context).canPop();

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          if (isPushed) _buildMainHeader(),
          _buildFilterBar(),
          Expanded(
            child: _buildGrid(_dummyTables),
          ),
        ],
      ),
    );
  }

  Widget _buildMainHeader() {
    return Container(
      height: 90,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios, size: 20),
            onPressed: () => Navigator.pop(context),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Container(
              height: 44,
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
                  contentPadding: const EdgeInsets.symmetric(vertical: 10),
                ),
              ),
            ),
          ),
          const SizedBox(width: 24),
          _buildHeaderIcon(Icons.calculate_outlined, isRed: true),
          _buildHeaderIcon(Icons.restaurant_menu),
          _buildHeaderIcon(Icons.dark_mode_outlined),
          _buildHeaderIcon(Icons.notifications_none),
          const SizedBox(width: 16),
          const CircleAvatar(
            radius: 18,
            backgroundImage: NetworkImage(
              'https://i.pravatar.cc/150?u=a042581f4e29026704d',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderIcon(IconData icon, {bool isRed = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isRed ? AppColors.redColor : const Color(0xFFF3F3F3),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          icon,
          color: isRed ? Colors.white : Colors.grey[600],
          size: 20,
        ),
      ),
    );
  }

  Widget _buildFilterBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              _buildDropdownFilter('Status: All', isSelected: true),
              const SizedBox(width: 12),
              _buildDropdownFilter('Floor: All'),
              const SizedBox(width: 12),
              _buildDropdownFilter('Zone: Indoor'),
            ],
          ),
          Container(
            height: 40,
            width: 250,
            decoration: BoxDecoration(
              color: const Color(0xFFF3F3F3),
              borderRadius: BorderRadius.circular(8),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                const Icon(Icons.search, color: Colors.grey, size: 20),
                const SizedBox(width: 10),
                Text(
                  'Search',
                  style: GoogleFonts.lato(color: Colors.grey, fontSize: 14),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdownFilter(String label, {bool isSelected = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: isSelected ? Colors.white : const Color(0xFFF3F3F3),
        borderRadius: BorderRadius.circular(8),
        border: isSelected
            ? Border.all(color: AppColors.redColor, width: 1)
            : Border.all(color: Colors.transparent, width: 1),
      ),
      child: Row(
        children: [
          Text(
            label,
            style: GoogleFonts.lato(
              color: isSelected ? AppColors.redColor : const Color(0xFF595959),
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
              fontSize: 14,
            ),
          ),
          const SizedBox(width: 10),
          Icon(
            Icons.keyboard_arrow_down,
            size: 18,
            color: isSelected ? AppColors.redColor : Colors.black54,
          ),
        ],
      ),
    );
  }

  Widget _buildGrid(List<SeatingPlanTableEntity> tables) {
    return LayoutBuilder(
      builder: (context, constraints) {
        double availableWidth = constraints.maxWidth;
        int crossAxisCount = (availableWidth / 300).floor();
        if (crossAxisCount < 1) crossAxisCount = 1;

        return GridView.builder(
          padding: const EdgeInsets.all(24),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            childAspectRatio: 1.5,
            crossAxisSpacing: 24,
            mainAxisSpacing: 24,
          ),
          itemCount: tables.length,
          itemBuilder: (context, index) {
            return _buildTableCard(tables[index]);
          },
        );
      },
    );
  }

  Widget _buildTableCard(SeatingPlanTableEntity table) {
    Color statusColor;
    String statusText = table.status.toLowerCase();

    switch (statusText) {
      case 'cleaning':
        statusColor = const Color(0xFF1890FF);
        break;
      case 'occupied':
        statusColor = AppColors.redColor;
        break;
      case 'available':
        statusColor = const Color(0xFF52C41A);
        break;
      default:
        statusColor = Colors.grey;
    }

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF9F9F9),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFEDEDED)),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                table.name,
                style: GoogleFonts.lato(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF262626),
                ),
              ),
              Text(
                table.status[0].toUpperCase() +
                    table.status.substring(1).toLowerCase(),
                style: GoogleFonts.lato(
                  color: statusColor,
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            'Capacity: ${table.capacity}',
            style: GoogleFonts.lato(
              fontSize: 16,
              color: const Color(0xFF8C8C8C),
              fontWeight: FontWeight.w500,
            ),
          ),
          const Spacer(),
          Text(
            '${table.zone?.name ?? 'Indoor'} . ${table.floor?.name ?? 'floor 1'}',
            style: GoogleFonts.lato(
              fontSize: 14,
              color: const Color(0xFFBFBFBF),
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }

  static List<SeatingPlanTableEntity> _getDummyTablesList() {
    return [
      _createDummyTable(1, 'T04', 'Cleaning', '2'),
      _createDummyTable(2, 'T06', 'Occupied', '4'),
      _createDummyTable(3, 'T03', 'Occupied', '6'),
      _createDummyTable(4, 'T01', 'Cleaning', '4'),
      _createDummyTable(5, 'T01', 'Cleaning', '4'),
      _createDummyTable(6, 'T04', 'Available', '2'),
      _createDummyTable(7, 'T06', 'Available', '4'),
      _createDummyTable(8, 'T03', 'Cleaning', '6'),
      _createDummyTable(9, 'T01', 'Occupied', '4'),
      _createDummyTable(10, 'T01', 'Occupied', '4'),
      _createDummyTable(11, 'T04', 'Cleaning', '2'),
      _createDummyTable(12, 'T06', 'Occupied', '4'),
      _createDummyTable(13, 'T03', 'Occupied', '6'),
      _createDummyTable(14, 'T01', 'Cleaning', '4'),
      _createDummyTable(15, 'T01', 'Cleaning', '4'),
      _createDummyTable(16, 'T04', 'Available', '2'),
      _createDummyTable(17, 'T06', 'Available', '4'),
      _createDummyTable(18, 'T03', 'Cleaning', '6'),
      _createDummyTable(19, 'T01', 'Occupied', '4'),
      _createDummyTable(20, 'T01', 'Occupied', '4'),
    ];
  }

  static SeatingPlanTableEntity _createDummyTable(
      int id, String name, String status, String capacity) {
    return SeatingPlanTableEntity(
      id: id,
      name: name,
      status: status,
      capacity: capacity,
      zone: const SeatingPlanZoneEntity(id: 1, name: 'Indoor'),
      floor: const SeatingPlanFloorEntity(id: 1, name: 'floor 1'),
    );
  }
}
