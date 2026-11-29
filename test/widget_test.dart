import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/app.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Momentum app smoke test and UI verification', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1200, 1000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const MomentumApp(savedTheme: 0, savedCity: 'Paris'));
    await tester.pump(const Duration(seconds: 2));

    // Verify updated quick launchers
    expect(find.text('Terminal'), findsOneWidget);
    expect(find.text('Hellcase'), findsOneWidget);
    expect(find.text('ÉcoleDirecte'), findsOneWidget);
    expect(find.text('CSGO-Skins'), findsOneWidget);

    // Verify settings gear button exists
    expect(find.byIcon(CupertinoIcons.gear_alt_fill), findsOneWidget);

    // Verify new widgets & cards
    expect(find.text('mvivibe.fr Uptime'), findsOneWidget);
    expect(find.text('Quick Notes'), findsOneWidget);
    expect(find.text('Crypto & Stocks'), findsOneWidget);
  });
}
