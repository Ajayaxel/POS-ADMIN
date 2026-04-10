import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pos/themes/appcolors.dart';

class PosHeader extends StatelessWidget {
  final bool isPushed;
  final ValueChanged<String>? onSearchChanged;

  const PosHeader({super.key, required this.isPushed, this.onSearchChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 90,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          if (isPushed)
            IconButton(
              icon: const Icon(Icons.arrow_back_ios, size: 20),
              onPressed: () => Navigator.pop(context),
            ),
          if (isPushed) const SizedBox(width: 8),

          // Custom Grid Icon at the start
          _buildHeaderIcon(Icons.grid_view_rounded, isGrey: true),
          const SizedBox(width: 16),

          Expanded(
            child: Container(
              height: 44,
              decoration: BoxDecoration(
                color: const Color(0xFFF5F6FA),
                borderRadius: BorderRadius.circular(8),
              ),
              child: TextField(
                onChanged: onSearchChanged,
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

  Widget _buildHeaderIcon(
    IconData icon, {
    bool isRed = false,
    bool isGrey = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isRed
              ? AppColors.redColor
              : isGrey
              ? Colors.transparent
              : const Color(0xFFF3F3F3),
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
}
