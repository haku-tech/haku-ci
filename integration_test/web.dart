import 'package:flutter/material.dart';
//import 'package:web/web.dart' as web;
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'package:example/main.dart' as app;

void main() {
  final IntegrationTestWidgetsFlutterBinding binding =
      IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('take screenshot', (WidgetTester tester) async {
    app.main();

    // Resize to iPhone 15: (393px × 852px) * 3 = 1179px × 2556px
    tester.binding.setSurfaceSize(const Size(393, 852));

    // Trigger a frame.
    await tester.pumpAndSettle();
    await binding.takeScreenshot('web');

    // // Verify that platform is retrieved.
    // expect(
    //   find.byWidgetPredicate(
    //     (Widget widget) =>
    //         widget is Text &&
    //         widget.data!
    //             .startsWith('Platform: ${web.window.navigator.platform}\n'),
    //   ),
    //   findsOneWidget,
    // );
  });
}
