import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../domain/entities/sort_option.dart';

class SortBottomSheet extends StatelessWidget {
  final SortOption currentOption;
  final ValueChanged<SortOption> onSelect;

  const SortBottomSheet({
    super.key,
    required this.currentOption,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: const Color(0xffe0e0e0),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Sort Courses By',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: const Color(0xff16161a),
            ),
          ),
          const SizedBox(height: 14),
          ...SortOption.values.map((option) {
            final isSelected = option == currentOption;
            return ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(
                option.label,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 15,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  color: isSelected ? const Color(0xff3a46f0) : const Color(0xff16161a),
                ),
              ),
              trailing: isSelected
                  ? const Icon(Icons.check_circle_rounded, color: Color(0xff3a46f0))
                  : const Icon(Icons.radio_button_unchecked_rounded, color: Color(0xffd0d4dc)),
              onTap: () {
                onSelect(option);
                Navigator.of(context).pop();
              },
            );
          }),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}
