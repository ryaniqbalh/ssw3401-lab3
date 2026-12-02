import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:travel_lab/main.dart';

void main() {
  testWidgets('Home shows its logo and each tab opens', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    expect(find.text('Book tickets'), findsOneWidget);
    expect(find.byType(Image), findsOneWidget);

    const destinations = {
      'Search': 'Search flights',
      'Tickets': 'Your tickets',
      'Profile': 'Traveler profile',
      'Home': 'Book tickets',
    };
    for (final entry in destinations.entries) {
      await tester.tap(find.text(entry.key));
      await tester.pumpAndSettle();
      expect(find.text(entry.value), findsOneWidget);
      expect(tester.takeException(), isNull);
    }
  });
}
