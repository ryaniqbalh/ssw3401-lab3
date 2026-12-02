import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import 'app_routes.dart';
import 'app_styles.dart';
import 'home_screen.dart';
import 'screens/flight_screens.dart';
import 'screens/hotel_screens.dart';
import 'screens/profile_screen.dart';
import 'screens/search_screen.dart';
import 'travel_data.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Jelajah', debugShowCheckedModeBanner: false,
      scrollBehavior: const _TravelScrollBehavior(),
      theme: ThemeData(scaffoldBackgroundColor: AppStyles.paper,
        colorScheme: ColorScheme.fromSeed(seedColor: AppStyles.teal).copyWith(
          primary: AppStyles.teal, onPrimary: Colors.white,
          surface: AppStyles.paper, onSurface: AppStyles.ink),
      ),
      home: const TravelShell(),
      routes: {
        AppRoutes.allFlights: (context) {
          final value = ModalRoute.of(context)?.settings.arguments;
          return FlightResultsScreen(query: value is FlightQuery ? value : const FlightQuery());
        },
        AppRoutes.allHotels: (context) {
          final value = ModalRoute.of(context)?.settings.arguments;
          return HotelsScreen(query: value is String ? value : '');
        },
        AppRoutes.ticket: (context) => _detail<Flight>(context, flights,
          (item) => BoardingPassScreen(flight: item)),
        AppRoutes.hotel: (context) => _detail<Stay>(context, stays,
          (item) => HotelDetailScreen(stay: item)),
      },
    );
  }

  Widget _detail<T>(BuildContext context, List<T> catalogue, Widget Function(T) page) {
    final index = ModalRoute.of(context)?.settings.arguments;
    if (index is int && index >= 0 && index < catalogue.length) {
      return page(catalogue[index]);
    }
    return Scaffold(appBar: AppBar(title: const Text('Item unavailable')),
      body: const Center(child: Text('Choose an item from the list.')));
  }
}

// Enables dragging the horizontal previews with a mouse during a Chrome demo.
class _TravelScrollBehavior extends MaterialScrollBehavior {
  const _TravelScrollBehavior();
  @override
  Set<PointerDeviceKind> get dragDevices => {...super.dragDevices, PointerDeviceKind.mouse};
}

class TravelShell extends StatefulWidget {
  const TravelShell({super.key});
  @override
  State<TravelShell> createState() => _TravelShellState();
}

class _TravelShellState extends State<TravelShell> {
  int _selectedIndex = 0;

  void _select(int index) => setState(() => _selectedIndex = index);

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(child: IndexedStack(index: _selectedIndex, children: [
      HomeScreen(openSearch: () => _select(1)),
      const SearchScreen(), const TicketsScreen(), const ProfileScreen(),
    ])),
    bottomNavigationBar: BottomNavigationBar(type: BottomNavigationBarType.fixed,
      currentIndex: _selectedIndex, onTap: _select,
      selectedItemColor: AppStyles.teal, unselectedItemColor: AppStyles.muted,
      backgroundColor: Colors.white,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
        BottomNavigationBarItem(icon: Icon(Icons.confirmation_number_outlined), label: 'Tickets'),
        BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
      ],
    ),
  );
}
