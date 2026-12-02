import 'package:flutter/material.dart';

import 'app_styles.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Row(
          children: [
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Jelajah', style: AppStyles.brand),
                  SizedBox(height: 4),
                  Text('Book tickets', style: AppStyles.heading),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Image.asset(
              'assets/images/jelajah.png',
              width: 48,
              height: 48,
              excludeFromSemantics: true,
            ),
          ],
        ),
      ],
    );
  }
}
