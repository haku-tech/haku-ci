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
      await tester.pump();
    } else {
      await tester.pumpAndSettle();           // first frame
    }

    await tester.pump(Duration(seconds: Platform.isAndroid ? 40 : 30)); // download timeout
    if (!Platform.isAndroid) {
      await tester.pumpAndSettle();           // push frame
    }
    await tester.pump(const Duration(seconds: 4)); // rendering timeout

    if (Platform.isAndroid) {
      await binding.convertFlutterSurfaceToImage();
      await tester.pump();
      await binding.takeScreenshot('android');
    } else if (Platform.isIOS) {
      await binding.takeScreenshot('ios');
    } else {
      await binding.takeScreenshot('PC');
    }
  });

}
