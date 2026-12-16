# Changelog

All notable changes to this project are documented here. Entries are grouped by type; repetitive documentation, CI, and dependency-only maintenance is summarized.

## Unreleased

### Changed

- Narrowed runtime dependency constraints to explicit current-version caret ranges: `meta` `^1.19.0`, `path` `^1.9.1`.

## 1.1.0

### Changed

- Raised the minimum Dart SDK constraint to `>=3.10.0 <4.0.0` for the current runtime dependency line.
- Updated runtime dependency constraints to the maximum resolvable line: `meta` `>=1.19.0 <3.0.0`, `path` `>=1.9.1 <3.0.0`.
- Updated fleet-internal dependency constraints to the new published line: `json_dart` `^1.1.0`.
- Updated development dependency constraints: `test` `^1.34.0`.

## 1.0.0

### Changed

- Advanced the package to the 1.x stabilization baseline as part of the fleet-wide major version reset.
- Narrowed the `json_dart` constraint to the 1.x stabilization line for publication, preventing mixed 0.x/1.x resolution across the fleet API surface.

### Fixed

- `copy` now rejects overlapping source and destination folders before deleting anything.
- Scaled textures remain valid WebP files.
- Missing-animation handling and move-animation logging are corrected.
- Signed integers in texture atlas values parse correctly.

## 0.2.8

### CI/Infra

- Upgraded the Fresher provenance badge.

## 0.2.7

### Docs

- Improved the README footer.

## 0.2.6

### Docs

- Corrected README content.

## 0.2.5

### Docs

- Added the webduet.de link to README.

## 0.2.4

### CI/Infra

- Upgraded dependencies.

## 0.2.3

### Docs

- Updated the cover artwork.

## 0.2.2

### Docs

- Expanded and reorganized the README, examples, badges, curated links, and contribution guidance.

### CI/Infra

- Upgraded dependencies and documented semver compatibility.

## 0.2.1

### Added

- Added a runnable example.

### Changed

- Replaced the local JSON extension implementation with the `json_dart` package.

### CI/Infra

- Added GitHub CI and README badges.

## 0.2.0

### CI/Infra

- Prepared the package for publication and upgraded dependencies.

## 0.1.1

### CI/Infra

- Upgraded dependencies.

## 0.1.0

### Added

- Initial release.
