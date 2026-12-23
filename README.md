# deepverse_game example

Example app for the [deepverse_game](https://pub.dev/packages/deepverse_game)
Flutter SDK: native online Ludo with bets and room invites, plus Deepverse
web games (Greedy, Teen Patti, and more) in a native-feeling player.

## Run

Replace the placeholder URLs, token, and app key in `lib/main.dart` with
your own server values, then:

```bash
flutter pub get
flutter run
```

Your server calls the game launch API with its app secret and returns the
launch reply to the app; never put an app secret in the app itself.
