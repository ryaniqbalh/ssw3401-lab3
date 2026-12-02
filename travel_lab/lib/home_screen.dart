import 'dart:math' as math;
import 'package:flutter/material.dart';

import 'app_media.dart';
import 'app_routes.dart';
import 'app_styles.dart';
import 'travel_data.dart';
import 'widgets/common.dart';
import 'widgets/hotel_card.dart';
import 'widgets/ticket_view.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.openSearch});
  final VoidCallback openSearch;

  @override
  Widget build(BuildContext context) {
    final navigator = Navigator.of(context);
    final upcoming = const FlightQuery().indices;
    return PageBody(child: LayoutBuilder(builder: (context, constraints) {
      final available = constraints.maxWidth - 40;
      final ticketWidth = math.min(340.0, available * 0.92);
      final stayWidth = math.min(255.0, available * 0.72);
      return ListView(
        primary: false, padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
        children: [
          Row(children: [
            const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Jelajah', style: AppStyles.brand),
              Text('Book tickets', style: AppStyles.heading),
            ])),
            Image.asset(AppMedia.logo, width: 48, height: 48, excludeFromSemantics: true),
          ]),
          const SizedBox(height: 20),
          Material(color: Colors.white, shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14), side: const BorderSide(color: AppStyles.line)),
            child: ListTile(key: const Key('home-search'), onTap: openSearch,
              leading: const Icon(Icons.search, color: AppStyles.teal),
              title: const Text('Search flights and hotels'),
              trailing: const Icon(Icons.arrow_forward, size: 18)),
          ),
          const SizedBox(height: 18),
          SectionHeading('Upcoming flights', buttonKey: const Key('home-all-flights'),
            onViewAll: () => navigator.pushNamed(AppRoutes.allFlights)),
          const SizedBox(height: 8),
          SingleChildScrollView(scrollDirection: Axis.horizontal, child: Row(
            crossAxisAlignment: CrossAxisAlignment.start, children: [
              for (final i in upcoming.take(2))
                Padding(padding: const EdgeInsets.only(right: 12), child: SizedBox(
                  width: ticketWidth, child: TicketView(flight: flights[i],
                    onTap: () => navigator.pushNamed(AppRoutes.ticket, arguments: i)),
                )),
            ],
          )),
          const SizedBox(height: 20),
          SectionHeading('Hotels', buttonKey: const Key('home-all-hotels'),
            onViewAll: () => navigator.pushNamed(AppRoutes.allHotels)),
          const SizedBox(height: 8),
          SingleChildScrollView(scrollDirection: Axis.horizontal, child: Row(children: [
            for (var i = 0; i < stays.length; i++)
              Padding(padding: const EdgeInsets.only(right: 12), child: SizedBox(
                width: stayWidth, height: 208 * MediaQuery.textScalerOf(context).scale(1),
                child: HotelCard(stay: stays[i],
                  onTap: () => navigator.pushNamed(AppRoutes.hotel, arguments: i)),
              )),
          ])),
        ],
      );
    }));
  }
}
