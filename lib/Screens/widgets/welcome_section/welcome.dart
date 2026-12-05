
import 'package:flutter/material.dart';

class WelcomeSection extends StatelessWidget {
  const WelcomeSection({super.key});

  @override
  Widget build(BuildContext context) {

    return Column(

      crossAxisAlignment: CrossAxisAlignment.start,

      children: [

        // Welcome Heading
        const Text(
          'Welcome Back!',

          style: TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.bold,
            color: Color(0xFF252525),
          ),
        ),

        const SizedBox(height: 5),

        // Welcome Subtitle
        const Text(
          "Let's organize your tasks today.",

          style: TextStyle(
            fontSize: 13,
            color: Color(0xFF999999),
          ),
        ),
      ],
    );
  }
}
