import 'dart:io' show Platform;
//import 'package:flutter/material.dart';
//import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'package:example/main.dart' as app;

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('want screenshot', (WidgetTester tester) async {
    app.main();

    if (Platform.isAndroid) {
      await binding.convertFlutterSurfaceToImage();
      await tester.pump(const Duration(seconds: 40)); // download timeout
      await tester.pumpAndSettle();                   // push frame
      await tester.pump(const Duration(seconds: 2));  // rendering timeout
      await binding.takeScreenshot('android');
      await tester.pump(const Duration(seconds: 1));
    } else {
      await tester.pumpAndSettle();                   // first frame
      for (int i = 0; i < 40; i++) {
        await tester.pump(const Duration(seconds: 1)); // download timeout
      }
      await tester.pumpAndSettle();                   // push frame
      await tester.pump(const Duration(seconds: 4));  // rendering timeout
      await binding.takeScreenshot(Platform.isIOS ? 'ios' : 'PC');
    }
  });

}
