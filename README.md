# haku-ci

## Roadmap

- [x] diff comparator
- [x] emulators
- [x] screenshot maker
- [x] same rendered image
- [x] fix web resize (https://github.com/flutter/flutter/issues/136109)
- [x] add ability to resize/compare in pixelmatch
- [ ] fix android resize (https://github.com/ReactiveCircus/android-emulator-runner/issues/200)

## Usage

* copy CI.yaml to your project
* copy /test_driver/ and /integration_test/ to your project
* install dependencies `flutter pub add integration_test --sdk flutter --dev`
* adjust tests to your project

## Development

```
flutter drive --driver=test_driver/integration_test.dart --target=integration_test/test.dart -d mobile

npx chromedriver --port=4444 &

flutter drive --driver=test_driver/integration_test.dart --target=integration_test/test.dart -d web-server  --browser-dimension=393x852@3
```
