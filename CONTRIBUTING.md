# Contributing to Mizan

Thanks for your interest in improving Mizan. The project is an independent, estimates-only Android app for electricity and gas bills, built with Flutter and licensed under the [Apache License 2.0](LICENSE).

## Ground rules

- Keep the app independent: do not add names, logos or claims implying affiliation with any government body or utility provider.
- Keep the estimates-only disclaimer on the home screen, results and privacy policy.
- Never commit signing keys, `android/key.properties`, keystore passwords or production AdMob IDs. Use Google's test IDs for development.
- Respect the [Code of Conduct](CODE_OF_CONDUCT.md).
- Report security issues according to [SECURITY.md](SECURITY.md), not in public issues.

## Development setup

Requirements:

- Flutter 3.50.1 (Dart 3.14) or newer compatible stable release.
- Android SDK for building and running the Android app.

```bash
flutter pub get
flutter analyze
flutter test
```

To run the app on a connected device or emulator:

```bash
flutter run
```

## Localization

- All UI strings live in `lib/core/l10n/app_<locale>.arb`; the template is `app_en.arb`.
- Every key must exist in all five languages: `en`, `ar`, `fr`, `es`, `de`.
- After editing ARB files, run:

```bash
flutter gen-l10n
```

- Arabic is the primary RTL layout; check UI changes in Arabic as well as English.
- The privacy policy is duplicated in `docs/privacy-policy.html` and the ARB `privacy*` keys. Update both together and keep the effective date in sync with `kPrivacyPolicyEffectiveDate`.

## Design system

- Use the shared tokens and theme in `lib/core/theme/` instead of hard-coded colours or spacing.
- Support light and dark themes and all three bundled fonts (Cairo, Tajawal, Alyamama).
- Keep layouts usable on narrow phones (320–360 dp wide).

## Tests and checks

- Add or update unit/widget tests for behaviour changes.
- Run before opening a pull request:

```bash
flutter analyze
flutter test
```

- `flutter test test/play_compliance_test.dart` guards the Play Store documentation, permissions, privacy policy and forbidden-brand checks. Keep it green.

## Play Store and documentation

- Release and compliance material lives in `docs/play/`.
- If you add a permission, SDK, analytics service or data collection, update `docs/play/permissions.md`, `docs/play/data-safety.md`, `docs/play/app-content.md`, the privacy policy and the in-app privacy text together.
- Keep store listing files in all five languages within Google Play length limits.

## Commits and pull requests

- Keep changes focused and describe them clearly in the PR template.
- Include before/after screenshots for UI changes.
- Do not bump the app version or rebuild release artifacts unless the change is intended for a release.

## License

By contributing, you agree that your contributions are licensed under the [Apache License 2.0](LICENSE).
