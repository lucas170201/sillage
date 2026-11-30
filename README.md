# Sillage

Local-first harm-reduction substance journal for Android and iOS.

**Your journal stays on your phone.** No account. No cloud sync. The only way data leaves the device is when *you* export a JSON backup.

> Not medical advice. For adults (18+). Substance information may be incomplete.

## Principles

- Journal (experiences, ingestions, notes) → SQLite on-device only
- Substance catalogue → bundled PsychonautWiki semantic data (CC BY 4.0), separate silo
- Open source (Apache-2.0)
- Languages: English + Français first
- Monetization (ads / subscriptions): explicitly out of scope for now

## Stack

- Flutter (Android + iOS)
- Drift / SQLite for the journal
- Riverpod
- `flutter gen-l10n` (en, fr)

## Develop

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

## Licence

- App code: [Apache License 2.0](LICENSE)
- PsychonautWiki semantic data: [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) — see [NOTICE](NOTICE)

Sillage is not affiliated with PsychonautWiki or PsychonautWiki Journal.
