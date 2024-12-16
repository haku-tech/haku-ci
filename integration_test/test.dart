import 'package:integration_test/integration_test.dart';

import 'native.dart' if (dart.library.js_interop) 'web.dart' as tests;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  tests.main();
}