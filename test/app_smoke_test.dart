import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:tier_bloom/features/auth/presentation/login_screen.dart';
import 'package:tier_bloom/features/event_details/presentation/event_details_screen.dart';

void main() {
  testWidgets('Login screen renders SKIP and auth options', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(home: LoginScreen()),
      ),
    );

    expect(find.text('SKIP'), findsOneWidget);
    expect(find.text('Continue with Google'), findsOneWidget);
    expect(find.text('Continue with Apple'), findsOneWidget);
    expect(find.text('Login with email'), findsOneWidget);
  });

  testWidgets('EventDetailsScreen renders event info and FAQ tabs',
      (tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: EventDetailsScreen(eventId: 'evt-featured-1'),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Manchester United vs City'), findsWidgets);
    expect(find.text('FAQS'), findsOneWidget);
    expect(find.text('Tickets'), findsOneWidget);
    expect(find.text('Hospitality'), findsOneWidget);
    expect(find.text('Venues'), findsOneWidget);
  });
}
