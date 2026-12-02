import 'app_media.dart';

// Fictional schedules, boarding references, hotels and rates for the lab.
const airportCities = <String, String>{
  'KUL': 'Kuala Lumpur', 'CGK': 'Jakarta', 'SIN': 'Singapore', 'PEN': 'Penang',
};

class Flight {
  const Flight({
    required this.number, required this.from, required this.to, required this.date,
    required this.departs, required this.arrives, required this.duration,
    required this.fare, required this.gate, required this.seat, required this.reference,
    this.previous = false,
  });

  final String number, from, to, date, departs, arrives, duration, gate, seat, reference;
  final int fare;
  final bool previous;
}

const flights = <Flight>[
  Flight(number: 'JE 102', from: 'KUL', to: 'CGK', date: '12 Dec 2026',
      departs: '08:30', arrives: '09:35', duration: '2h 05m', fare: 210,
      gate: 'C12', seat: '12A', reference: 'JL26102'),
  Flight(number: 'JE 218', from: 'KUL', to: 'SIN', date: '13 Dec 2026',
      departs: '14:15', arrives: '15:25', duration: '1h 10m', fare: 190,
      gate: 'B06', seat: '08F', reference: 'JL26218'),
  Flight(number: 'JE 305', from: 'KUL', to: 'PEN', date: '14 Dec 2026',
      departs: '17:05', arrives: '18:05', duration: '1h 00m', fare: 130,
      gate: 'A09', seat: '14C', reference: 'JL26305'),
  Flight(number: 'JE 091', from: 'SIN', to: 'KUL', date: '28 Nov 2026',
      departs: '10:10', arrives: '11:20', duration: '1h 10m', fare: 185,
      gate: 'D03', seat: '11B', reference: 'JL26091', previous: true),
];

class FlightQuery {
  const FlightQuery({this.from = '', this.to = '', this.previous = false});
  final String from, to;
  final bool previous;

  List<int> get indices => [
    for (var i = 0; i < flights.length; i++)
      if (flights[i].previous == previous &&
          (from.isEmpty || flights[i].from == from) &&
          (to.isEmpty || flights[i].to == to)) i,
  ];
}

class Stay {
  const Stay({
    required this.name, required this.city, required this.district, required this.photo,
    required this.rate, required this.room, required this.summary, required this.nearby,
    required this.amenities,
  });
  final String name, city, district, photo, room, summary, nearby;
  final int rate;
  final List<String> amenities;
}

const stays = <Stay>[
  Stay(name: 'Courtyard House', city: 'Penang', district: 'George Town',
    photo: AppMedia.courtyard, rate: 180, room: 'Courtyard queen',
    summary: 'Green shutters open onto a shaded courtyard. Woven furniture and timber floors give this small guesthouse a quiet place to come back to after exploring the city.',
    nearby: 'Spend the morning on foot in the old town, then return to the courtyard for a break from the afternoon heat.',
    amenities: ['Courtyard', 'Breakfast', 'Wi-Fi', 'Air conditioning']),
  Stay(name: 'Harbour House', city: 'Singapore', district: 'Waterfront',
    photo: AppMedia.harbour, rate: 320, room: 'Harbour king',
    summary: 'A wide window frames the harbour from a light oak room. The reading chair by the glass makes an easy spot to watch the boats after a day in the city.',
    nearby: 'Head down to the waterfront promenade in the evening. The lobby has a neighbourhood map for exploring on foot.',
    amenities: ['Harbour view', 'Wi-Fi', 'Gym', 'Luggage storage']),
  Stay(name: 'Menteng Studio', city: 'Jakarta', district: 'Menteng',
    photo: AppMedia.studio, rate: 220, room: 'Garden studio',
    summary: 'Terracotta walls and warm walnut frame a compact studio in leafy Menteng. A writing desk beside the window leaves room to plan the next morning over coffee.',
    nearby: 'Explore the local coffee shops and leafy streets near the studio. Ask the desk for a short walking route before setting out.',
    amenities: ['Desk', 'Coffee station', 'Wi-Fi', 'Air conditioning']),
];

List<int> findStays(String input) {
  final term = input.trim().toLowerCase();
  return [
    for (var i = 0; i < stays.length; i++)
      if ([stays[i].name, stays[i].city, stays[i].district]
          .any((value) => value.toLowerCase().contains(term))) i,
  ];
}
