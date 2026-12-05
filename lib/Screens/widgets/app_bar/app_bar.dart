
import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget
    implements PreferredSizeWidget {

  const CustomAppBar({super.key});

  // AppBar Height
  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {

    return AppBar(

      // Background Color
      backgroundColor: const Color(0xFFF8FAF8),

      // Remove Shadow
      elevation: 0,

      // Center Title
      centerTitle: true,

      // App Title
      title: const Text(
        'Task Manager',

        style: TextStyle(
          color: Color(0xFF252525),
          fontSize: 19,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
