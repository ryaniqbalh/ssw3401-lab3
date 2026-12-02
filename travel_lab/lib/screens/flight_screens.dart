import 'package:flutter/material.dart';

import '../app_media.dart';
import '../app_routes.dart';
import '../app_styles.dart';
import '../travel_data.dart';
import '../widgets/common.dart';
import '../widgets/ticket_view.dart';

class TicketsScreen extends StatefulWidget {
  const TicketsScreen({super.key});
  @override
  State<TicketsScreen> createState() => _TicketsScreenState();
}

class _TicketsScreenState extends State<TicketsScreen> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final indices = FlightQuery(previous: _tab == 1).indices;
    return PageBody(child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Padding(padding: const EdgeInsets.fromLTRB(20, 24, 20, 2), child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          const Text('Your tickets', style: AppStyles.heading),
          const SizedBox(height: 16),
          AppTicketTabs(labels: const ['Upcoming', 'Previous'], selected: _tab,
            onChanged: (value) => setState(() => _tab = value)),
        ],
      )),
      Expanded(child: indices.isEmpty
        ? const Center(child: Text('No tickets in this group.'))
        : _FlightList(indices: indices)),
    ]));
  }
}

class FlightResultsScreen extends StatelessWidget {
  const FlightResultsScreen({super.key, required this.query});
  final FlightQuery query;

  @override
  Widget build(BuildContext context) {
    final indices = query.indices;
    return Scaffold(
      appBar: AppBar(title: Text(query.previous ? 'Previous flights' : 'Flight results')),
      body: SafeArea(child: PageBody(child: indices.isEmpty
        ? EmptyResults(title: 'No matching flights', hint: 'Try another route or choose Any airport.',
            onBack: () => Navigator.pop(context))
        : _FlightList(indices: indices))),
    );
  }
}

class _FlightList extends StatelessWidget {
  const _FlightList({required this.indices});
  final List<int> indices;

  @override
  Widget build(BuildContext context) => ListView.separated(primary: false,
    padding: const EdgeInsets.all(20), itemCount: indices.length,
    separatorBuilder: (context, i) => const SizedBox(height: 16),
    itemBuilder: (context, row) {
      // A filtered row can be row 0 while its ticket is index 1 in the catalogue.
      final index = indices[row];
      return TicketView(key: ValueKey('list-flight-$index'), flight: flights[index],
        onTap: () => Navigator.pushNamed(context, AppRoutes.ticket, arguments: index));
    },
  );
}

class BoardingPassScreen extends StatelessWidget {
  const BoardingPassScreen({super.key, required this.flight});
  final Flight flight;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Boarding pass')),
    body: SafeArea(child: Center(child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 670),
      child: ListView(padding: const EdgeInsets.fromLTRB(20, 16, 20, 28), children: [
        TicketView(flight: flight, detailed: true),
        const SizedBox(height: 16),
        Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(
          color: Colors.white, border: Border.all(color: AppStyles.line),
          borderRadius: BorderRadius.circular(18)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            const Text('Passenger details', style: TextStyle(
              color: AppStyles.ink, fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 14),
            const InfoField('Passenger', 'Jelajah traveler'),
            const Divider(height: 26),
            Row(children: [
              Expanded(child: InfoField('Gate', flight.gate)),
              Expanded(child: InfoField('Seat', flight.seat)),
              Expanded(child: InfoField('Fare', 'RM ${flight.fare}')),
            ]),
            const Divider(height: 26),
            Row(children: [
              Expanded(child: InfoField('Departure · ${flight.from}', flight.departs)),
              Expanded(child: InfoField('Arrival · ${flight.to}', flight.arrives)),
            ]),
            const SizedBox(height: 8),
            const Text('Times are local to each airport.', style: TextStyle(color: AppStyles.muted)),
            const Divider(height: 26),
            Image.asset(AppMedia.barcode(flight.reference), height: 58, fit: BoxFit.contain,
              semanticLabel: 'Barcode for ${flight.reference}'),
            const SizedBox(height: 5),
            Text(flight.reference, textAlign: TextAlign.center,
              style: const TextStyle(letterSpacing: 2, color: AppStyles.ink)),
          ]),
        ),
      ]),
    ))),
  );
}
