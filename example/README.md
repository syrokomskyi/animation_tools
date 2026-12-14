# Example

This example demonstrates `animation_tools` in a single-file Dart program: the owl Spine fixture is copied and scaled to three quarters through the library API.

## Prerequisites

- A Dart SDK matching the package constraint in `pubspec.yaml`.
- Package dependencies installed in the repository root.

## Run

From the package repository root:

```sh
dart pub get
dart run example/main.dart
```

The program reads the fixture from `test/data/owl` and writes the scaled copy into `_output/owl_75`. The example source is `example/main.dart`; it resolves the package through the repository root rather than its own `pubspec.yaml`.
