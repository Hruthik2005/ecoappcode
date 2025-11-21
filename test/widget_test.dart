// EcoSync Widget Tests
//
// Tests for the EcoSync Blue Carbon Registry application.

import 'package:flutter_test/flutter_test.dart';
import 'package:ecosync/main.dart';

void main() {
  testWidgets('EcoSync app loads welcome screen', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const EcoSyncApp());
    await tester.pumpAndSettle();

    // Verify that the welcome screen loads
    expect(find.text('EcoSync'), findsOneWidget);
    
    // Verify that the Get Started button exists
    expect(find.text('Get Started'), findsOneWidget);
    
    // Verify that the main tagline is present
    expect(find.text('Restore Earth,\nOne Tree at a Time'), findsOneWidget);
  });
}
