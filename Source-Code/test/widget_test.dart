import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shielda/main.dart';
import 'package:shielda/services/progress_store.dart';

void main() {
  testWidgets('SHIELDA home renders and navigates across tabs', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final store = ProgressStore();
    await store.load();

    await tester.pumpWidget(ShieldaApp(store: store));
    await tester.pumpAndSettle();

    // Home screen displays app branding and hero action
    expect(find.text('SHIELDA'), findsWidgets);
    expect(find.text('WELCOME TO SHIELDA'), findsOneWidget);
    expect(find.text('Why Cyber Safety Matters'), findsOneWidget);
    expect(find.text('Learning Options'), findsOneWidget);
    expect(find.text('Featured Topics'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);

    // Navigate to Topics tab
    await tester.tap(find.text('Topics'));
    await tester.pumpAndSettle();
    expect(find.text('Awareness Topics'), findsOneWidget);
    expect(find.text('Phishing & Fake Messages'), findsOneWidget);

    // Navigate to Quiz tab
    await tester.tap(find.text('Quiz'));
    await tester.pumpAndSettle();
    expect(find.text('Knowledge Check'), findsOneWidget);
    expect(find.textContaining('Question 1 of'), findsOneWidget);

    // Navigate to Reference tab
    await tester.tap(find.text('Reference'));
    await tester.pumpAndSettle();
    expect(find.text('Quick Reference'), findsOneWidget);
    expect(find.text('Action Steps'), findsOneWidget);
    expect(find.text('Glossary'), findsOneWidget);
    expect(find.text('Helplines'), findsOneWidget);

    // Toggle dark theme works cleanly
    await store.toggleDarkMode();
    await tester.pumpAndSettle();
    expect(store.isDarkMode, isTrue);

    // Basic check that scaffold is present
    expect(find.byType(Scaffold), findsWidgets);
  });
}
