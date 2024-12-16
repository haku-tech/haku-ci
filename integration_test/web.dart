//import 'package:flutter/material.dart';
//import 'package:web/web.dart' as web;
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'package:pokeball/main.dart' as app;

void main() {
  final IntegrationTestWidgetsFlutterBinding binding =
      IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('verify text', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    app.main();

    // Trigger a frame.
    await tester.pumpAndSettle();

    // Take a screenshot.
    await binding.takeScreenshot(
      'platform_name',
      // The optional parameter 'args' can be used to pass values to the
      // [integrationDriver.onScreenshot] handler
      // (see test_driver/extended_integration_test.dart). For example, you
      // could look up environment variables in this test that were passed to
      // the run command via `--dart-define=`, and then pass the values to the
      // [integrationDriver.onScreenshot] handler through this 'args' map.
      <String, Object?>{
        'someArgumentKey': 'someArgumentValue',
      },
    );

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