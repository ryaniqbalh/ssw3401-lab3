import 'package:flutter/material.dart';

import '../app_styles.dart';
import '../travel_data.dart';

class HotelCard extends StatelessWidget {
  const HotelCard({super.key, required this.stay, required this.onTap});
  final Stay stay;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
    color: Colors.white,
    shape: RoundedRectangleBorder(
      side: const BorderSide(color: AppStyles.line), borderRadius: BorderRadius.circular(16)),
    clipBehavior: Clip.antiAlias,
    child: InkWell(onTap: onTap, child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Expanded(child: Image.asset(stay.photo, fit: BoxFit.cover,
          semanticLabel: 'Guest room at ${stay.name}')),
        Padding(padding: const EdgeInsets.fromLTRB(12, 9, 12, 11), child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(stay.city, style: AppStyles.brand.copyWith(fontSize: 12)),
            Text(stay.name, maxLines: 2, overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: AppStyles.ink, fontWeight: FontWeight.bold, fontSize: 17)),
            const SizedBox(height: 3),
            Text('RM ${stay.rate} / night', style: const TextStyle(color: AppStyles.muted)),
          ],
        )),
      ],
    )),
  );
}
