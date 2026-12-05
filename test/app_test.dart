import 'package:agricultural_expert/app.dart';
import 'package:agricultural_expert/core/preferences/app_preferences.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _pumpApp(WidgetTester tester, Map<String, Object> stored) async {
  SharedPreferences.setMockInitialValues(stored);
  final preferences = await SharedPreferences.getInstance();

  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  await tester.pumpWidget(
    ProviderScope(
      overrides: [sharedPreferencesProvider.overrideWithValue(preferences)],
      child: const AgriculturalExpertApp(),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('phone width shows bottom navigation with five destinations', (
    tester,
  ) async {
    await _pumpApp(tester, {'preferences.language': 'en'});

    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationRail), findsNothing);
    expect(find.text('Diagnose'), findsWidgets);
    expect(find.text('Plant library'), findsWidgets);
    expect(find.text('History'), findsWidgets);
    expect(find.text('Assistant'), findsWidgets);
  });

  testWidgets('Arabic preference renders Arabic copy under RTL direction', (
    tester,
  ) async {
    await _pumpApp(tester, {'preferences.language': 'ar'});

    expect(find.text('الرئيسية'), findsWidgets);
    final context = tester.element(find.byType(NavigationBar));
    expect(Directionality.of(context), TextDirection.rtl);
  });
}
