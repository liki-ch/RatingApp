// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:rating_application/main.dart';

void main() {
  testWidgets('Sri Lankan Restaurant Rating App launches with welcome screen', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const RestaurantRatingApp());

    // Verify that the app launches with the welcome screen
    expect(find.text('Sri Lankan\nRestaurant Guide'), findsOneWidget);
    expect(find.text('Discover authentic Sri Lankan cuisine\nand rate your favorite restaurants'), findsOneWidget);
    
    // Verify that the welcome screen buttons are present
    expect(find.text('Get Started'), findsOneWidget);
    expect(find.text('Sign In'), findsOneWidget);
    expect(find.text('Continue as Guest'), findsOneWidget);
  });

  testWidgets('Guest mode navigation works correctly', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const RestaurantRatingApp());

    // Tap the "Continue as Guest" button
    await tester.tap(find.text('Continue as Guest'));
    await tester.pumpAndSettle();

    // Verify that we navigate to the main app screen
    expect(find.text('Discover Sri Lankan Cuisine'), findsOneWidget);
    
    // Verify that the bottom navigation is present
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Favorites'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
  });
}
