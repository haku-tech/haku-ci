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

    // On Android, this is required prior to taking the screenshot.
    if (Platform.isAndroid) {
      await binding.convertFlutterSurfaceToImage();
      await tester.pump(Duration(seconds: 15));
    }

    // Pump a frame before taking the screenshot.
    await tester.pumpAndSettle();
    if (Platform.isAndroid) {
      await binding.takeScreenshot('android');
    } else if (Platform.isIOS){
      await binding.takeScreenshot('ios');
    } else {
      await binding.takeScreenshot('native');
    }

    if (Platform.isAndroid) {
      await tester.pump(Duration(seconds: 1));
    }
  });

}