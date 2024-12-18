import 'package:flutter/material.dart';
//import 'package:web/web.dart' as web;
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'package:example/main.dart' as app;

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('want screenshot', (WidgetTester tester) async {
    app.main();

    // iPhone 15: (393px × 852px) * 3 = 1179px × 2556px
    //await tester.binding.setSurfaceSize(const Size(1179, 2556));

    // Wait for load
    await tester.pump(Duration(seconds: 15));

    // Trigger a frame.
    await tester.pumpAndSettle();
    await binding.takeScreenshot('web');

    // Wait before leave
    await tester.pump(Duration(seconds: 1));
  });
}
