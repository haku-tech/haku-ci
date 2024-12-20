# haku-ci

## Roadmap

- [x] emulators
- [x] screenshots
- [x] same image
- [x] comparator (pixelmatch)
- [ ] same size (web, avd.ini) 1179x2556@3 393×852@1 

## Usage

* copy CI.yaml to your project
* copy /test_driver/ and /integration_test/ to your project
* install dependencies `flutter pub add integration_test --sdk flutter --dev`
* adjust tests to your project

## Development

```
flutter drive --driver=test_driver/integration_test.dart --target=integration_test/test.dart -d mobile

npx chromedriver --port=4444 --verbose &

flutter drive --driver=test_driver/integration_test.dart --target=integration_test/test.dart -d web-server
```