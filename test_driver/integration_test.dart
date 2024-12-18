import 'dart:io';
//import 'package:flutter/widgets.dart';
import 'package:integration_test/integration_test_driver_extended.dart';

Future<void> main() async {
  // Create screenshots directory if it doesn't exist
  final screenshotsDir = Directory('screenshots');
  if (!screenshotsDir.existsSync()) {
    screenshotsDir.createSync();
  }

  await integrationDriver(
    onScreenshot: (String name, List<int> screenshotBytes, [Map<String, Object?>? args]) async {
      final File image = File('screenshots/$name.png');
      image.writeAsBytesSync(screenshotBytes);
      
      // Return false if the screenshot is invalid.
      return true;
    },
  );
}