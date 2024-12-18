# haku-ci

## Roadmap

- [x] emulators
- [x] screenshots
- [x] same image
- [ ] same size
- [ ] comparator

## Usage

* copy CI.yaml to your project
* copy /test_driver/ and /integration_test/ to your project
* install dependencies `flutter pub add integration_test --sdk flutter --dev`
* adjust tests to your project

## Development

```
flutter drive --driver=test_driver/integration_test.dart --target=integration_test/test.dart -d mobile

flutter drive --driver=test_driver/integration_test.dart --target=integration_test/test.dart -d chrome
```