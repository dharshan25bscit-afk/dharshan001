import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shielda/main.dart';
import 'package:shielda/services/progress_store.dart';

void main() {
  testWidgets('SHIELDA home renders and navigates across all 7 sections', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final store = ProgressStore();
    await store.load();

    await tester.pumpWidget(ShieldaApp(store: store));
    await tester.pumpAndSettle();

    // Home screen displays app branding, intro, options, and CTA
    expect(find.text('SHIELDA'), findsWidgets);
    expect(find.text('WELCOME TO SHIELDA'), findsOneWidget);
    expect(find.text('Why Cyber Safety Matters'), findsOneWidget);
    expect(find.text('Learning Options'), findsOneWidget);
    expect(find.text('Featured Topics'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);

    // Navigate to Dashboard
    await tester.tap(find.text('Dashboard'));
    await tester.pumpAndSettle();
    expect(find.text('LEARNING PROGRESS'), findsOneWidget);
    expect(find.text('Quiz Scores'), findsOneWidget);
    expect(find.text('Recommended Topics'), findsOneWidget);
    expect(find.text('Safety Awareness Tips'), findsOneWidget);

    // Navigate to Learn
    await tester.tap(find.text('Learn'));
    await tester.pumpAndSettle();
    expect(find.text('Phishing & Fake Messages'), findsOneWidget);

    // Navigate to Cyber Threats
    await tester.tap(find.text('Cyber Threats'));
    await tester.pumpAndSettle();
    expect(find.text('Recognize Threats Before Acting'), findsOneWidget);

    // Navigate to Safety Tips
    await tester.tap(find.text('Safety Tips'));
    await tester.pumpAndSettle();
    expect(find.text('Small Daily Habits Prevent Big Losses'), findsOneWidget);

    // Navigate to Quiz
    await tester.tap(find.text('Quiz'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Question 1 of'), findsOneWidget);

    // Navigate to Resources
    await tester.tap(find.text('Resources'));
    await tester.pumpAndSettle();
    expect(find.text('Action Steps'), findsOneWidget);
    expect(find.text('Glossary'), findsOneWidget);
    expect(find.text('Helplines'), findsOneWidget);

    // Navigate to About Us
    await tester.tap(find.text('About Us'));
    await tester.pumpAndSettle();
    expect(find.text('Our Mission'), findsOneWidget);

    // Toggle dark theme works cleanly
    await store.toggleDarkMode();
    await tester.pumpAndSettle();
    expect(store.isDarkMode, isTrue);

    expect(find.byType(Scaffold), findsWidgets);
  });
}
