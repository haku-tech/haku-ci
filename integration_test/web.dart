import 'package:flutter/material.dart';
//import 'package:web/web.dart' as web;
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'package:example/main.dart' as app;

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('want screenshot', (WidgetTester tester) async {

    // issue: https://github.com/flutter/flutter/issues/136109
    // iPhone 15: (393px × 852px) * 3 = 1179px × 2556px
    await binding.setSurfaceSize(Size(393,852));

    app.main();

    await binding.convertFlutterSurfaceToImage();

    await tester.pumpAndSettle();             // first frame
    await tester.pump(Duration(seconds: 15)); // load timeout
    await tester.pumpAndSettle();             // push frame
    await tester.pump(Duration(seconds: 1));  // rendering timeout

    await binding.takeScreenshot('web');
  });
}
