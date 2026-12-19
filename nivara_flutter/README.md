# NIVARA · a local Flutter companion

A standalone Android and iOS frontend for a fictional patient, Tara, and caregiver, Nila. All content is synthetic. Use fictional details only. No accounts, servers, external AI, microphone capture, notification delivery or streaming services are required.

## Run

Use a Flutter SDK with Dart 3.14.3 or compatible newer Dart 3 and the Material UI package in pubspec.lock. From this directory run

~~~sh
flutter pub get
flutter devices
flutter run -d <device-id>
~~~

For Android use an Android SDK and emulator or USB-connected device. For iOS use Xcode on a Mac with a simulator or provisioned phone. The gallery picker requests access through the platform. Audio comes from two original local WAV files. No credentials or environment files are required.

## Try the demo

1. Choose Get started, then Patient. Use the sample pairing code 246810, or Explore demo. Choose a mood, check a routine item, browse an album or play a game.
2. Open Profile to change language, theme, text scale, simple mode or motion. Switch role to see the same data from the caregiver side. The caregiver forms accept fictional email addresses and passwords of at least six characters. They only validate locally. Reset sends no email.
3. Choose Story intake. Enter a few sentences and optionally add a person, relationship, date, place, interest or photo. Review creates local suggestions from sentence boundaries and form fields. Check the excerpt, edit the candidate, choose game inclusion separately and explicitly approve or reject each one. Pending and rejected suggestions stay out of the album. Use YYYY-MM-DD for event dates.
4. From Memories, add or edit an entry, choose a sample picture or a local image, attach one of the two bundled soundtracks, search the gallery and open a photo to zoom. Music supports play, pause and favourites.
5. Daily care supports weekly, daily and one-time tasks. Select a day before adding an item. Completion is tracked per date. Open alerts to read, resolve, dismiss or mark them unread. Progress combines illustrative seed rounds with session results. Response time is an approximate active duration per attempt. These numbers describe demo activity only.
6. Play a round from Games. Match pairs, put dates in order, tap covered strips to reveal a photo, identify family, match a label to a picture or enter a name. The voice screen simulates states using a timer and returns editable example text. Simulate error exercises retry. Chat uses scripted replies.

## Structure and state

- lib/app/app.dart wires Riverpod, GoRouter, Flutter localization and the route table.
- lib/core contains Material 3 styling, shared controls and eight ARB resources. The delegate reads packaged resources. Proper names and user-entered content are preserved.
- lib/shared/demo.dart contains the local repository, models and state. SharedPreferences retains language, favourite game, scale, motion, theme and simple mode. Other changes live in memory during the current run and are shared between roles. Logout returns to the welcome screen. Restart to reset the fictional household.
- lib/features contains access, dashboards, routine, alerts, gallery, review, games, music, voice and chat interfaces. Integration points are the repository, local game state, simulated intake, scripted chat and voice state machine.
- assets/family.png is an original generated fictional contact sheet. Audio is synthesized by tool/music.dart. Google Fonts Playfair Display, Source Sans 3 and Noto Sans Indic files are bundled with their OFL licenses.

## Checks

~~~sh
flutter analyze
flutter test
flutter test tool/preview_test.dart
~~~

Analysis reported no issues. Eleven tests passed, covering local state, ARB parity, form errors, patient and caregiver navigation, search, role and theme switching, all eight languages, 320 and 720 logical pixel layouts, enlarged text, voice retry, explicit approval, game controls, timeline completion and caregiver task creation. The additional rendering test produced the phone previews in previews/. They are Flutter test renders, not native device screenshots.

Native Android and iOS installation, audio output, gallery permissions and assistive technology behavior still need device testing. Translations have not had native-speaker review.
