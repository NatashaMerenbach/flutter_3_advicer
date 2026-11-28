import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_3_advicer/main.dart';
import 'package:flutter_3_advicer/2_application/core/services/theme_service.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets('shows advice page and toggles theme', (tester) async {
    final themeService = ThemeService();
    await tester.pumpWidget(
      ChangeNotifierProvider(create: (_) => themeService, child: const MyApp()),
    );

    expect(find.text('Welcome to Advicer!'), findsOneWidget);
    expect(find.text('Get Advice'), findsOneWidget);
    await tester.tap(find.text('Get Advice'));
    await tester.pump();
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('Getting Advice...'), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
    await tester.pump();
    expect(find.byType(CircularProgressIndicator), findsNothing);
    expect(find.textContaining('fake advice to test'), findsOneWidget);
    await tester.tap(find.text('Get Advice'));
    await tester.pump();
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
    await tester.pump();
    final wasDark = themeService.isDarkMode;
    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();
    expect(themeService.isDarkMode, !wasDark);
    expect(tester.takeException(), isNull);
  });
}
