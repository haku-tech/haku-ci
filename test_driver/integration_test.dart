import 'dart:io';
//import 'package:flutter/widgets.dart';
import 'package:pixelmatch/utils.dart';
import 'package:integration_test/integration_test_driver_extended.dart';
import 'dart:ui';
import 'dart:typed_data';

Future<void> main() async {
  // Create screenshots directory if it doesn't exist
  final screenshotsDir = Directory('screenshots');
  if (!screenshotsDir.existsSync()) {
    screenshotsDir.createSync();
  }

  await integrationDriver(
    onScreenshot: (String name, List<int> screenshotBytes, [Map<String, Object?>? args]) async {
      final bytes = (Platform.isIOS) ?
        await resizeRawImage(screenshotBytes, 393, 852) :
        screenshotBytes;

      // save screenshots
      final File image = File('screenshots/$name.png');
      image.writeAsBytesSync(bytes);
      
      // Return false if the screenshot is invalid.
      return true;
    },
  );
}