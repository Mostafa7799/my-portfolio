import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_portfolio/app.dart';
import 'package:my_portfolio/state/app_settings_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  // The portfolio is a responsive web app; the full navbar only renders at
  // desktop widths (>= 900px). Pin a desktop viewport for deterministic tests.
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  Future<void> pumpAtDesktop(WidgetTester tester, Widget app) async {
    tester.view.physicalSize = const Size(1440, 1024);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(app);
    await tester.pumpAndSettle();
  }

  testWidgets('renders hero actions', (tester) async {
    final controller = AppSettingsController();
    await pumpAtDesktop(tester, PortfolioApp(controller: controller));

    expect(find.text('Senior Flutter Developer'), findsOneWidget);
    expect(find.text('View Projects'), findsOneWidget);
    expect(find.text('View CV'), findsOneWidget);
    expect(find.text('Download CV'), findsOneWidget);
  });

  testWidgets('supports Arabic locale rendering', (tester) async {
    final controller = AppSettingsController();
    await controller.toggleLanguage();
    await pumpAtDesktop(tester, PortfolioApp(controller: controller));

    expect(find.text('الرئيسية'), findsWidgets);
    expect(find.text('عرض المشاريع'), findsOneWidget);
  });

  testWidgets('renders project filter tabs', (tester) async {
    final controller = AppSettingsController();
    await pumpAtDesktop(tester, PortfolioApp(controller: controller));

    // Filter chips include the count suffix; Open Source tab is removed.
    expect(find.textContaining('All · 24'), findsOneWidget);
    expect(find.textContaining('Published · 21'), findsOneWidget);
    expect(find.textContaining('Open Source'), findsNothing);
  });
}
