import 'package:flutter/material.dart';

import '../app_media.dart';
import '../app_routes.dart';
import '../app_styles.dart';
import '../travel_data.dart';
import '../widgets/common.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final upcoming = const FlightQuery().indices.length;
    const previousQuery = FlightQuery(previous: true);
    return PageBody(child: ListView(primary: false, padding: const EdgeInsets.all(20),
      children: [
        const Text('Traveler profile', style: AppStyles.heading),
        const SizedBox(height: 18),
        ListTile(contentPadding: EdgeInsets.zero,
          leading: Image.asset(AppMedia.logo, width: 44, height: 44),
          title: const Text('Jelajah traveler'),
          subtitle: const Text('Demo itinerary')),
        const Divider(height: 26),
        ListTile(leading: const Icon(Icons.flight_takeoff), title: const Text('Upcoming flights'),
          subtitle: Text('$upcoming in the itinerary'), trailing: const Icon(Icons.chevron_right),
          onTap: () => Navigator.pushNamed(context, AppRoutes.allFlights)),
        ListTile(leading: const Icon(Icons.history), title: const Text('Previous flights'),
          subtitle: Text('${previousQuery.indices.length} in the itinerary'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => Navigator.pushNamed(context, AppRoutes.allFlights, arguments: previousQuery)),
        const SizedBox(height: 18),
        const Text('The schedules, boarding passes, hotels and rates shown here are sample data for this lab.',
          style: TextStyle(color: AppStyles.muted)),
      ],
    ));
  }
}
