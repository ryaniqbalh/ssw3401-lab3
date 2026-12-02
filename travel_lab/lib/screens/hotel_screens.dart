import 'package:flutter/material.dart';

import '../app_routes.dart';
import '../app_styles.dart';
import '../travel_data.dart';
import '../widgets/common.dart';
import '../widgets/hotel_card.dart';

class HotelsScreen extends StatelessWidget {
  const HotelsScreen({super.key, this.query = ''});
  final String query;

  @override
  Widget build(BuildContext context) {
    final indices = findStays(query);
    return Scaffold(appBar: AppBar(title: Text(query.isEmpty ? 'All hotels' : 'Hotel results')),
      body: SafeArea(child: PageBody(child: indices.isEmpty
        ? EmptyResults(title: 'No matching hotels', hint: 'Try a hotel name, city or neighbourhood.',
            onBack: () => Navigator.pop(context))
        : LayoutBuilder(builder: (context, constraints) {
            final columns = (constraints.maxWidth / 180).floor().clamp(1, 3).toInt();
            return GridView.builder(padding: const EdgeInsets.all(16), itemCount: indices.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: columns,
                mainAxisSpacing: 14, crossAxisSpacing: 14,
                mainAxisExtent: 230 * MediaQuery.textScalerOf(context).scale(1)),
              itemBuilder: (context, row) {
                final index = indices[row];
                return HotelCard(key: ValueKey('grid-stay-$index'), stay: stays[index],
                  onTap: () => Navigator.pushNamed(context, AppRoutes.hotel, arguments: index));
              },
            );
          }))),
    );
  }
}

class HotelDetailScreen extends StatelessWidget {
  const HotelDetailScreen({super.key, required this.stay});
  final Stay stay;

  @override
  Widget build(BuildContext context) => Scaffold(body: PageBody(child: CustomScrollView(
    key: const Key('hotel-detail-scroll'), slivers: [
      SliverAppBar(pinned: true, expandedHeight: 264, backgroundColor: AppStyles.deep,
        foregroundColor: Colors.white,
        flexibleSpace: FlexibleSpaceBar(titlePadding: const EdgeInsetsDirectional.only(
          start: 66, end: 16, bottom: 14), title: Text(stay.name, maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          background: Stack(fit: StackFit.expand, children: [
            Image.asset(stay.photo, fit: BoxFit.cover, semanticLabel: 'Guest room at ${stay.name}'),
            const DecoratedBox(decoration: BoxDecoration(gradient: LinearGradient(
              begin: Alignment.topCenter, end: Alignment.bottomCenter,
              colors: [Color(0x66000000), Colors.transparent, Color(0xBA051C1D)]))),
          ]),
        ),
      ),
      SliverSafeArea(top: false, sliver: SliverPadding(
        padding: const EdgeInsets.fromLTRB(20, 22, 20, 36),
        sliver: SliverToBoxAdapter(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('${stay.district} · ${stay.city}', style: AppStyles.brand),
          const SizedBox(height: 10),
          Text('RM ${stay.rate} / night', style: AppStyles.heading.copyWith(fontSize: 26)),
          const SizedBox(height: 16),
          const SectionHeading('The room'),
          const SizedBox(height: 6),
          Text(stay.summary, style: const TextStyle(height: 1.55)),
          const SizedBox(height: 20),
          const SectionHeading('Amenities'),
          const SizedBox(height: 8),
          Wrap(spacing: 8, runSpacing: 6, children: [
            for (final amenity in stay.amenities) Chip(label: Text(amenity)),
          ]),
          const SizedBox(height: 18),
          const SectionHeading('Around the hotel'),
          const SizedBox(height: 6),
          Text(stay.nearby, style: const TextStyle(height: 1.55)),
          const Divider(height: 30),
          InfoField('Room type', stay.room),
          const SizedBox(height: 14),
          const Row(children: [
            Expanded(child: InfoField('Check-in', 'From 14:00')),
            Expanded(child: InfoField('Check-out', 'By 12:00')),
          ]),
          const SizedBox(height: 16),
          OutlinedButton.icon(onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back), label: const Text('Go back')),
        ])),
      )),
    ],
  )));
}
