import 'package:flutter/material.dart';

import '../app_routes.dart';
import '../app_styles.dart';
import '../travel_data.dart';
import '../widgets/common.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  int _tab = 0;
  String _from = '', _to = '';
  final _hotelController = TextEditingController();

  void _findHotels() {
    FocusScope.of(context).unfocus();
    Navigator.pushNamed(context, AppRoutes.allHotels, arguments: _hotelController.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    final sameAirport = _from.isNotEmpty && _from == _to;
    const offerQuery = FlightQuery(from: 'KUL', to: 'SIN');
    final offerMatches = offerQuery.indices;
    return PageBody(child: ListView(primary: false,
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 28), children: [
        const Text('Search', style: AppStyles.heading),
        const SizedBox(height: 16),
        AppTicketTabs(labels: const ['Flights', 'Hotels'], selected: _tab,
          onChanged: (value) => setState(() => _tab = value)),
        const SizedBox(height: 18),
        if (_tab == 0) ...[
          _AirportField(fieldKey: const Key('departure'), label: 'Departure',
            icon: Icons.flight_takeoff, value: _from,
            onChanged: (value) => setState(() => _from = value)),
          const SizedBox(height: 12),
          _AirportField(fieldKey: const Key('arrival'), label: 'Arrival',
            icon: Icons.flight_land, value: _to,
            onChanged: (value) => setState(() => _to = value)),
          if (sameAirport) const Padding(padding: EdgeInsets.only(top: 8),
            child: Text('Choose two different airports.', style: TextStyle(color: Color(0xFF943D21)))),
          const SizedBox(height: 14),
          FilledButton.icon(key: const Key('find-tickets'),
            onPressed: sameAirport ? null : () => Navigator.pushNamed(context,
              AppRoutes.allFlights, arguments: FlightQuery(from: _from, to: _to)),
            icon: const Icon(Icons.search), label: const Text('Find tickets')),
        ] else ...[
          TextField(key: const Key('hotel-query'),
            decoration: AppStyles.input('Hotel or city', Icons.hotel_outlined, hint: 'e.g. Singapore'),
            textInputAction: TextInputAction.search,
            controller: _hotelController,
            onSubmitted: (_) => _findHotels()),
          const SizedBox(height: 14),
          FilledButton.icon(key: const Key('find-hotels'), onPressed: _findHotels,
            icon: const Icon(Icons.search), label: const Text('Find hotels')),
        ],
        if (offerMatches.isNotEmpty || stays.isNotEmpty) ...[
          const SizedBox(height: 24),
          const SectionHeading('Travel offers'),
          const SizedBox(height: 10),
          LayoutBuilder(builder: (context, constraints) {
            final width = constraints.maxWidth >= 600
                ? (constraints.maxWidth - 12) / 2
                : constraints.maxWidth;
            return Wrap(spacing: 12, runSpacing: 12, children: [
              if (offerMatches.isNotEmpty)
                SizedBox(width: width, child: _FlightOffer(
                  flight: flights[offerMatches.first], onTap: () =>
                      Navigator.pushNamed(context, AppRoutes.allFlights, arguments: offerQuery))),
              if (stays.isNotEmpty)
                SizedBox(width: width, child: _StayOffer(stay: stays.first, onTap: () =>
                    Navigator.pushNamed(context, AppRoutes.hotel, arguments: 0))),
            ]);
          }),
        ],
      ],
    ));
  }

  @override
  void dispose() {
    _hotelController.dispose();
    super.dispose();
  }
}

class _AirportField extends StatelessWidget {
  const _AirportField({required this.fieldKey, required this.label, required this.icon,
    required this.value, required this.onChanged});
  final Key fieldKey;
  final String label, value;
  final IconData icon;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) => InputDecorator(
    decoration: AppStyles.input(label, icon),
    child: DropdownButtonHideUnderline(child: DropdownButton<String>(
      key: fieldKey, isExpanded: true, isDense: true, value: value,
      items: [
        const DropdownMenuItem(value: '', child: Text('Any airport')),
        for (final item in airportCities.entries)
          DropdownMenuItem(value: item.key, child: Text('${item.key} · ${item.value}')),
      ],
      onChanged: (choice) { if (choice != null) onChanged(choice); },
    )),
  );
}

class _FlightOffer extends StatelessWidget {
  const _FlightOffer({required this.flight, required this.onTap});
  final Flight flight;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(color: AppStyles.honey, borderRadius: BorderRadius.circular(18),
      clipBehavior: Clip.antiAlias, child: InkWell(onTap: onTap,
        child: Stack(children: [
          const Positioned(right: -12, top: -22, child: Icon(
            Icons.flight_takeoff, size: 128, color: Color(0x24A46C3C))),
          Padding(padding: const EdgeInsets.all(18), child: Column(
            crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('Fly to Singapore', style: TextStyle(
                fontWeight: FontWeight.bold, fontSize: 21, color: AppStyles.ink)),
              const SizedBox(height: 4),
              Text('${airportCities[flight.from]} to ${airportCities[flight.to]} · RM ${flight.fare}'),
              const SizedBox(height: 12),
              const Row(mainAxisSize: MainAxisSize.min, children: [
                Text('See flight', style: TextStyle(fontWeight: FontWeight.bold, color: AppStyles.deep)),
                SizedBox(width: 6), Icon(Icons.arrow_forward, size: 18, color: AppStyles.deep),
              ]),
            ],
          )),
        ]),
      ));
  }
}

class _StayOffer extends StatelessWidget {
  const _StayOffer({required this.stay, required this.onTap});
  final Stay stay;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
    color: AppStyles.deep, borderRadius: BorderRadius.circular(18),
    clipBehavior: Clip.antiAlias,
    child: InkWell(onTap: onTap, child: Stack(children: [
      Positioned.fill(child: Image.asset(stay.photo, fit: BoxFit.cover,
        excludeFromSemantics: true)),
      const Positioned.fill(child: DecoratedBox(decoration: BoxDecoration(
        gradient: LinearGradient(colors: [Color(0xDF092F31), Color(0x77123838)])))),
      Padding(padding: const EdgeInsets.all(18), child: Column(
        crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Stay in ${stay.city}', style: const TextStyle(
            fontSize: 21, color: Colors.white, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text('${stay.name} · RM ${stay.rate} / night', style: const TextStyle(color: Colors.white)),
          const SizedBox(height: 12),
          const Row(mainAxisSize: MainAxisSize.min, children: [
            Text('See hotel', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            SizedBox(width: 6), Icon(Icons.arrow_forward, size: 18, color: Colors.white),
          ]),
        ],
      )),
    ])),
  );
}
