[warpgogol®](https://warpgogol.com) · open engineering

Command-line tool and library for batch-processing Spine animation folders in Dart: copy, scale, rename, remove, and filter animations across the atlas, skeleton, and image files.
Spine is the only supported format today; the tool runs on the Dart VM.

[![Pub version](https://img.shields.io/pub/v/animation_tools.svg)](https://pub.dev/packages/animation_tools)
[![CI](https://github.com/syrokomskyi/animation_tools/actions/workflows/dart-ci.yml/badge.svg)](https://github.com/syrokomskyi/animation_tools/actions/workflows/dart-ci.yml)
[![Pub points](https://img.shields.io/pub/points/animation_tools)](https://pub.dev/packages/animation_tools/score)

[pub.dev](https://pub.dev/packages/animation_tools) | [API reference](https://pub.dev/documentation/animation_tools/latest/) | [Repository](https://github.com/syrokomskyi/animation_tools) | [License](https://github.com/syrokomskyi/animation_tools/blob/master/LICENSE)

## Quick start

### AI-agent-assisted use

Copy one of these prompts into your coding agent. Each prompt is a single line in the source; the page wraps it visually, and copying still yields the complete prompt.

**Integrate the package into your project:**

> Add the Dart package `animation_tools` to this project. Use `package:animation_tools/spine/spine_animation_tools.dart` and the package's `SpineAnimationTools` class instead of handwritten animation-file surgery. Create a minimal working example and make any required `pubspec.yaml` changes.

**Rescale a Spine animation set for a game build:**

> Scale a folder of Spine animations to 75 percent with `animation_tools` in a Dart command-line program. Copy the source folder first, scale the copy, report which files changed, and make any required project changes.

### Deterministic setup

Install the package:

```sh
dart pub add animation_tools
```

Import it:

```dart
import 'package:animation_tools/animation_tools.dart';
```

Use the library to copy a Spine folder and scale the copy:

```dart
final tools = SpineAnimationTools('./assets/owl');
await tools.copy('./_output/owl_75');
await tools.scale(0.75);
```

Or drive the same operations from the command line — see the usage examples below.

## Capability map

One format family — [Spine](https://esotericsoftware.com) skeleton JSON, texture atlas, and image files — processed as one coherent unit.

| Member | Kind | Description |
| --- | --- | --- |
| `SpineAnimationTools` | class | Entry point bound to one animation folder; validates structure with `check`. |
| `copy` | method | Copies the folder, renaming the animation files inside when the folder name changes. |
| `scale` | method | Rescales the texture image, atlas regions, and skeleton geometry by a numeric factor. |
| `moveAnimation` | method | Renames one animation inside the skeleton. |
| `removeAnimation` | method | Deletes one animation and its references. |
| `leaveAnimations` | method | Filters the skeleton down to a named set of animations. |
| `delete` | method | Removes the animation folder. |
| `bin/main.dart` | executable | CLI front end exposing the same operations as `--`-options. |

## Usage

The tool expects a naming convention: inside the animation folder `NAME`, the three Spine files are `NAME.atlas`, `NAME.json`, and `NAME.webp`.

![A Spine animation processed by the tool — the owl test fixture](https://raw.githubusercontent.com/syrokomskyi/animation_tools/master/test/data/owl/owl.webp)

The image above is the texture of the owl fixture shipped in `test/data` — a real animation the test suite copies, scales, and edits.

### Library use

The examples assume the import:

```dart
import 'package:animation_tools/spine/spine_animation_tools.dart';
```

```dart
final tools = SpineAnimationTools('./assets/owl');
await tools.check();

await tools.copy('./_output/owl_75');
await tools.scale(0.75);
await tools.moveAnimation('idle', 'idle_1');
await tools.leaveAnimations(['walk', 'run']);
```

`check` validates that all three files exist and that the atlas references the texture before any mutating operation.

### Command-line use

The same operations are exposed as options of the executable in `bin/main.dart`:

```sh
dart run bin/main.dart --source path/to/owl --copy path/to/owl_copy --scale 0.75
dart run bin/main.dart --source path/to/owl --move_animation 'idle idle_1'
dart run bin/main.dart --source path/to/owl --leave_animations 'idle walk run'
```

Options chain in one invocation: copy and scale compose, as in the first example. The executable ships inside the package rather than as a published standalone binary; the library API is the surface intended for dependent applications.

Use the capability map for the complete API surface. Generated API documentation gives member-level signatures.

## Platform notes and limitations

The package depends on `dart:io` and runs on the Dart VM — command-line and server. It does not compile for the browser.

Spine is the only supported format. The naming convention is strict: folder name determines the three file names, and the texture must be WebP.

Operations mutate files in place — scale included. Copy the animation folder first when the original must survive.

## Verification

CI runs on Dart stable on Ubuntu. The workflow checks formatting, runs static analysis, and executes unit tests.

See [Dart CI](https://github.com/syrokomskyi/animation_tools/actions/workflows/dart-ci.yml) and the [test suite](https://github.com/syrokomskyi/animation_tools/tree/master/test).

## Contributing

Read [CONTRIBUTING.md](https://github.com/syrokomskyi/animation_tools/blob/master/CONTRIBUTING.md) before opening a pull request. Use [GitHub issues](https://github.com/syrokomskyi/animation_tools/issues) for bug reports and feature proposals.

## Acknowledgements

No additional acknowledgements are recorded for this package.

## License and attribution

This package is distributed under the [MIT License](https://github.com/syrokomskyi/animation_tools/blob/master/LICENSE).

Originally created by Andrii Syrokomskyi.
Maintained by Warpgogol as part of Warpgogol Open Engineering.

[![fresher](https://img.shields.io/badge/maintained%20using-fresher-darkgreen.svg?style=for-the-badge)](https://github.com/syrokomskyi/fresher "Keeps Projects Up to Date")

**Small tools. Serious engineering.**

Read the source. Run the tests. Decide for yourself.

[warpgogol®](https://warpgogol.com) · open engineering
