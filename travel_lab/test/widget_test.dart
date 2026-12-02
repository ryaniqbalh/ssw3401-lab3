import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:travel_lab/app_media.dart';
import 'package:travel_lab/main.dart';
import 'package:travel_lab/travel_data.dart';

Future<void> openApp(WidgetTester tester, {Size size = const Size(390, 820)}) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = size;
  addTearDown(tester.view.resetDevicePixelRatio);
  addTearDown(tester.view.resetPhysicalSize);
  await tester.pumpWidget(const MyApp());
  await tester.pumpAndSettle();
}

Future<void> tapVisible(WidgetTester tester, Finder target) async {
  await tester.ensureVisible(target);
  await tester.tap(target);
  await tester.pumpAndSettle();
}

Future<void> openTab(WidgetTester tester, String label) async {
  final tab = find.descendant(of: find.byType(BottomNavigationBar), matching: find.text(label));
  await tapVisible(tester, tab);
}

Future<void> chooseAirport(WidgetTester tester, String field, String option) async {
  await tapVisible(tester, find.byKey(Key(field)));
  await tester.tap(find.text(option).last);
  await tester.pumpAndSettle();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('The flight filters preserve the original catalogue indices', () {
    expect(const FlightQuery().indices, [0, 1, 2]);
    expect(const FlightQuery(from: 'KUL', to: 'SIN').indices, [1]);
    expect(const FlightQuery(from: 'PEN', to: 'CGK').indices, isEmpty);
    expect(const FlightQuery(previous: true).indices, [3]);
    expect(findStays('  jaKARta '), [2]);
    expect(findStays('harbour'), [1]);
  });

  test('All local photos, the logo and each boarding barcode are bundled', () async {
    for (final path in [
      AppMedia.logo, ...stays.map((hotel) => hotel.photo),
      ...flights.map((flight) => AppMedia.barcode(flight.reference)),
    ]) {
      expect((await rootBundle.load(path)).lengthInBytes, greaterThan(0), reason: path);
    }
  });

  testWidgets('Home opens the second flight and returns to the list', (tester) async {
    await openApp(tester);
    expect(find.text('Book tickets'), findsOneWidget);
    await tapVisible(tester, find.byKey(const Key('home-all-flights')));
    await tapVisible(tester, find.byKey(const Key('list-flight-1')));
    expect(find.text('Boarding pass'), findsOneWidget);
    expect(find.text('JL26218'), findsOneWidget);
    expect(find.text('08F'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Flight results'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Book tickets'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Search opens the matching ticket and handles an empty route', (tester) async {
    await openApp(tester, size: const Size(320, 740));
    await tapVisible(tester, find.byKey(const Key('home-search')));
    await chooseAirport(tester, 'departure', 'KUL · Kuala Lumpur');
    await chooseAirport(tester, 'arrival', 'SIN · Singapore');
    await tapVisible(tester, find.byKey(const Key('find-tickets')));
    expect(find.byKey(const Key('list-flight-0')), findsNothing);
    await tapVisible(tester, find.byKey(const Key('list-flight-1')));
    expect(find.text('JL26218'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();
    await chooseAirport(tester, 'departure', 'SIN · Singapore');
    expect(find.text('Choose two different airports.'), findsOneWidget);
    await chooseAirport(tester, 'arrival', 'CGK · Jakarta');
    await tapVisible(tester, find.byKey(const Key('find-tickets')));
    expect(find.text('No matching flights'), findsOneWidget);
    await tapVisible(tester, find.text('Back to search'));
    expect(find.byKey(const Key('departure')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('The second hotel scrolls and Back returns to the grid', (tester) async {
    await openApp(tester);
    await tapVisible(tester, find.byKey(const Key('home-all-hotels')));
    expect(find.byType(GridView), findsOneWidget);
    await tapVisible(tester, find.byKey(const Key('grid-stay-1')));
    expect(find.text('Harbour House'), findsOneWidget);
    expect(find.text('Waterfront · Singapore'), findsOneWidget);
    await tester.drag(find.byKey(const Key('hotel-detail-scroll')), const Offset(0, -430));
    await tester.pumpAndSettle();
    await tapVisible(tester, find.text('Go back'));
    expect(find.text('All hotels'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Hotel search, previous tickets and profile work on desktop', (tester) async {
    await openApp(tester, size: const Size(1100, 760));
    await openTab(tester, 'Search');
    await tapVisible(tester, find.widgetWithText(TextButton, 'Hotels'));
    await tester.enterText(find.byKey(const Key('hotel-query')), 'Jakarta');
    await tapVisible(tester, find.byKey(const Key('find-hotels')));
    expect(find.byKey(const Key('grid-stay-0')), findsNothing);
    await tapVisible(tester, find.byKey(const Key('grid-stay-2')));
    expect(find.text('Menteng Studio'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Jakarta'), findsOneWidget);
    await openTab(tester, 'Tickets');
    await tapVisible(tester, find.widgetWithText(TextButton, 'Previous'));
    expect(find.text('JE 091'), findsOneWidget);
    await openTab(tester, 'Profile');
    expect(find.text('Traveler profile'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Empty hotel results return to the editable search', (tester) async {
    await openApp(tester);
    await openTab(tester, 'Search');
    await tapVisible(tester, find.widgetWithText(TextButton, 'Hotels'));
    await tester.enterText(find.byKey(const Key('hotel-query')), 'Oslo');
    await tapVisible(tester, find.byKey(const Key('find-hotels')));
    expect(find.text('No matching hotels'), findsOneWidget);
    await tapVisible(tester, find.text('Back to search'));
    await tester.enterText(find.byKey(const Key('hotel-query')), 'Penang');
    await tapVisible(tester, find.byKey(const Key('find-hotels')));
    expect(find.byKey(const Key('grid-stay-0')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
