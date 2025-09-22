# Repository Guidelines

## Project Structure & Module Organization
`lib/` holds the Flutter application code; start new features by creating feature-specific subdirectories (for example, `lib/features/inventory/`). Platform integrations live in `android/`, `ios/`, `linux/`, `macos/`, `web/`, and `windows/`. Shared assets belong under `assets/` once created, and tests for any module should mirror the directory structure in `test/`.

## Build, Test, and Development Commands
Run `flutter pub get` to sync dependencies after editing `pubspec.yaml`. Use `flutter analyze` to catch style and lint issues, and `flutter test` to execute the full test suite. During interactive development, `flutter run -d <device>` launches the app on a connected simulator or device; prefer `flutter run -d chrome` for quick web iteration.

## Coding Style & Naming Conventions
Follow Dart's official style: two-space indentation, lowerCamelCase for variables and methods, UpperCamelCase for classes, and snake_case for file names. Format code with `flutter format .` (or `dart format` on specific files) before committing. Keep widgets small and composable, and group feature logic inside dedicated folders inside `lib/features/`.

## Testing Guidelines
Use the default Flutter test runner via `flutter test`, writing unit tests under `test/unit/` and widget or golden tests under `test/widget/` as you expand coverage. Name test files to mirror their source, e.g., `lib/features/inventory/item_service.dart` → `test/features/inventory/item_service_test.dart`. Target meaningful coverage on new code and document notable gaps in pull requests.

## Commit & Pull Request Guidelines
Adopt Conventional Commits (e.g., `feat: add expiry badge widget`) for clarity while the repository's history is still forming. Each pull request should include a concise summary, related issue links, screenshots or screen recordings for UI-facing changes, and a checklist of tests run (`flutter analyze`, `flutter test`, device-specific runs when relevant). Keep commits focused and rebase before opening a PR to maintain a linear history.
