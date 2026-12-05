
import 'package:flutter/material.dart';

class EmptyState extends StatelessWidget {
  const EmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 35),
        child: Column(
          children: [
            const Icon(
              Icons.task_alt,
              size: 55,
              color: Color(0xFF198754),
            ),

            const SizedBox(height: 12),

            const Text(
              'No tasks found',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: Color(0xFF252525),
              ),
            ),

            const SizedBox(height: 6),

            const Text(
              'Add a new task to get started!',
              style: TextStyle(
                fontSize: 13,
                color: Color(0xFF999999),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
