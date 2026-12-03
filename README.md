# Student Grades

Student Grades is the Flutter Lab 4 app in this repository. It shows a class list held in memory, a running average, a pass or fail icon for each grade, and a control to sort by grade. The interface is Hebrew and laid out right to left.

**Owner:** Rojeh Safieh, final-year Software Engineering student, cybersecurity track, Kinneret Academic College.

The Dart package name is `hello_app` (version `1.0.0+1`). The `MaterialApp` title is `Grades`. The Android launcher label is `hello_app`.

## Features

The only screen is `GradesPage` in `lib/main.dart`.

- The page state starts with four students: נועה (92), דנה (71), יוסף (54), and עומר (48).
- The app bar title is the class average, prefixed with `ממוצע:` and formatted to one decimal place. The average is the sum of the current grades divided by the number of students. An empty list uses `0`.
- A grade of 55 or higher shows a green check icon (`Icons.check_circle`). A lower grade shows a red cancel icon (`Icons.cancel`).
- Each row shows the student's name and a subtitle `ציון:` followed by the numeric grade.
- A minus button and a plus button change that student's grade by one. The stored grade stays inside 0 through 100.
- The sort button toggles `_sortByGrade`. When it is off, rows follow the list order above and the tooltip is `מיין לפי ציון`. When it is on, the screen shows a copy of the list ordered by grade from highest to lowest, the button is selected, and the tooltip is `סדר מקורי`.
- The app hides the debug banner and builds its color scheme from `Colors.deepPurple`. A `Directionality` widget sets `TextDirection.rtl` for the whole interface.

## Stack

- Flutter application on the stable channel. `.metadata` records revision `c197ca5199e9ee5661e865596c9c07294dfab51c`.
- Dart SDK constraint `^3.13.7`. `pubspec.lock` records Dart `>=3.13.7 <4.0.0` and Flutter `>=3.18.0-18.0.pre.54`.
- UI code imports `package:flutter/material.dart`. `pubspec.yaml` sets `uses-material-design: true`.
- Direct dependency: `cupertino_icons` `^1.0.8` (locked at `1.0.9`).
- Dev dependencies: `flutter_test` from the SDK, and `flutter_lints` `^6.0.0`.
- `analysis_options.yaml` includes `package:flutter_lints/flutter.yaml` and excludes `build/**` and `android/**`.
- `publish_to` is `none`.
- Android is the platform project in the repository. Application id `com.example.hello_app`. `MainActivity` is a Kotlin `FlutterActivity`. Android Gradle Plugin `9.1.0`, Kotlin Android plugin `2.4.0`, Gradle `9.3.1`. Java and Kotlin target JVM 17. `compileSdk`, `minSdk`, and `targetSdk` come from the Flutter Gradle plugin. AndroidX is enabled.

## How to run

Use a Flutter SDK that satisfies the Dart constraint above. From the repository root:

```bash
flutter pub get
flutter run
```

`flutter run` builds the app and starts it on a connected device or emulator.

Static analysis uses the options file above:

```bash
flutter analyze
```

`flutter test` runs `test/widget_test.dart`. That file is the Flutter template counter smoke test named `Counter increments smoke test`. It pumps `MyApp`, expects the text `0`, taps an add icon, and expects the text `1`.

## Project structure

```
.
├── lib/main.dart              # MyApp, Student, and GradesPage
├── test/widget_test.dart      # template counter widget test
├── pubspec.yaml               # package name, SDK pin, dependencies
├── pubspec.lock
├── analysis_options.yaml
├── .metadata                  # Flutter revision, channel, and project type
├── android/                   # Android embedding and launcher resources
│   ├── settings.gradle.kts
│   ├── build.gradle.kts
│   ├── gradle.properties
│   ├── gradle/wrapper/gradle-wrapper.properties
│   └── app/
│       ├── build.gradle.kts
│       └── src/main/
│           ├── AndroidManifest.xml
│           ├── kotlin/com/example/hello_app/MainActivity.kt
│           └── res/           # launch theme, launch background, launcher icons
└── README.md
```

`Student` stores a `name` and a mutable `grade`. `GradesPage` is the stateful list screen. The Android tree also contains the default debug and profile manifests and the mipmap launcher icons.
