import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:social_media_app/main.dart';

void main() {
  testWidgets('Social Media App UI with Drawer test', (WidgetTester tester) async {
    await tester.pumpWidget(const SocialMediaApp());
    await tester.pumpAndSettle();

    // Verify App Bar Title
    expect(find.text('SocialFeed'), findsOneWidget);

    // Verify Burger Menu icon exists
    expect(find.byIcon(Icons.menu), findsOneWidget);

    // Open the drawer
    await tester.tap(find.byIcon(Icons.menu));
    await tester.pumpAndSettle();

    // Verify Account info inside the drawer is visible
    expect(find.text('Your Name'), findsOneWidget);
    expect(find.text('yourname@example.com'), findsOneWidget);
  });
}