import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_3d_controller/flutter_3d_controller.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pixelmatch/utils.dart';

import 'package:example/main.dart';

void main() {
  testWidgets('App renders 3D viewers smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Flutter 3D Controller Example'), findsOneWidget);
    expect(find.byType(Flutter3DViewer), findsNWidgets(2));
    expect(find.byIcon(Icons.play_arrow), findsOneWidget);
  });

  test('Screenshot artifacts match across platforms', () async {
    final iosFile = File('screenshots/ios/ios.png');
    final webFile = File('screenshots/web/web.png');
    final androidFile = File('screenshots/android/android.png');

    final files = [iosFile, webFile, androidFile];
    final allExist = files.every((f) => f.existsSync());

    if (!allExist) {
      if (Platform.environment.containsKey('CI')) {
        final missing = files
            .where((f) => !f.existsSync())
            .map((f) => f.path)
            .join(', ');
        fail('Missing CI screenshot artifacts: $missing');
      }
      return;
    }

    final webImg = await readPng(webFile.path);
    var iosImg = await readPng(iosFile.path);
    var androidImg = await readPng(androidFile.path);

    if (iosImg.width != webImg.width || iosImg.height != webImg.height) {
      iosImg = await resizeImage(iosImg, webImg.width, webImg.height);
    }
    if (androidImg.width != webImg.width || androidImg.height != webImg.height) {
      androidImg = await resizeImage(androidImg, webImg.width, webImg.height);
    }

    final (iosWebDiff, _) = await imgPixelmatch(iosImg, webImg, {
      'threshold': 0.1,
    });
    final (androidWebDiff, _) = await imgPixelmatch(androidImg, webImg, {
      'threshold': 0.1,
    });

    expect(iosWebDiff, lessThan(0.05));
    expect(androidWebDiff, lessThan(0.05));
  });
}
