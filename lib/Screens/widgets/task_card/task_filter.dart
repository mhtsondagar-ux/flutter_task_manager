
import 'package:flutter/material.dart';

class TaskFilter extends StatelessWidget {
  final String selectedFilter;
  final ValueChanged<String> onFilterChanged;

  const TaskFilter({
    super.key,
    required this.selectedFilter,
    required this.onFilterChanged,
  });

  @override
  Widget build(BuildContext context) {
    // Filter Options
    final List<String> filters = [
      'All',
      'Pending',
      'Completed',
    ];

    return Row(
      children: filters.map((filter) {

        // Check Selected Filter
        final bool isSelected = selectedFilter == filter;

        return Expanded(
          child: GestureDetector(
            onTap: () {
              onFilterChanged(filter);
            },

            child: Container(
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(vertical: 13),

              decoration: BoxDecoration(
                color: isSelected
                    ? const Color(0xFFE8F5EC)
                    : Colors.white,

                borderRadius: BorderRadius.circular(12),

                border: Border.all(
                  color: isSelected
                      ? const Color(0xFF198754)
                      : const Color(0xFFE5E5E5),
                  width: isSelected ? 1.5 : 1,
                ),
              ),

              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  // Selected Check Icon
                  if (isSelected) ...[
                    const Icon(
                      Icons.check,
                      size: 18,
                      color: Color(0xFF198754),
                    ),
                    const SizedBox(width: 5),
                  ],

                  Text(
                    filter,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: isSelected
                          ? const Color(0xFF198754)
                          : Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
