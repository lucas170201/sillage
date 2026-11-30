# Sillage

Local-first harm-reduction substance journal for **Android** and **iOS**.

**Your journal stays on your phone.** No account. No cloud sync. Data leaves the device only when *you* export a JSON backup.

> Not medical advice. Adults only (18+). Substance information may be incomplete or inaccurate. In an emergency, contact local emergency services.

## Features (MVP direction)

- Offline journal (experiences, ingestions, notes) in on-device SQLite
- Substance catalogue from PsychonautWiki **semantic** data (CC BY 4.0)
- Interaction awareness & duration timelines (roadmap)
- JSON export / import for backups you control
- English + Français UI first

## Privacy

| Data | Storage | Network |
| --- | --- | --- |
| Journal | App-private SQLite | Never (except user export) |
| Settings | Local prefs | Never |
| Substance catalogue | Bundled JSON | Optional future refresh ≠ journal |

See [SECURITY.md](SECURITY.md).

## Stack

- Flutter (Android + iOS)
- Drift / SQLite
- Riverpod
- `flutter gen-l10n` (`en`, `fr`)

## Develop

```bash
flutter pub get
dart run build_runner build
flutter analyze
flutter test
flutter run
```

### Refresh substance catalogue

```bash
python3 tool/fetch_substances.py
```

This downloads PsychonautWiki semantic data (CC BY 4.0) into
`assets/substances/catalogue.json`. See `NOTICE`.

### iOS / TestFlight

See [docs/DEBUTANT_MAC_TESTFLIGHT.md](docs/DEBUTANT_MAC_TESTFLIGHT.md) (débutant) or [docs/TESTFLIGHT.md](docs/TESTFLIGHT.md) for a beginner walkthrough
(Mac required — Apple Developer Program + App Store Connect).

### Publish this repo to GitHub (maintainer)

1. Authenticate the GitHub CLI: `gh auth login`
2. From the project root:

```bash
chmod +x tool/bootstrap_github.sh
REPO_NAME=sillage VISIBILITY=public ./tool/bootstrap_github.sh
```

3. In GitHub → **Settings → Branches**, protect `main` (PR required + CI checks).

## Licence

- Application code: [Apache License 2.0](LICENSE)
- PsychonautWiki semantic data: [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) — see [NOTICE](NOTICE)

Sillage is not affiliated with or endorsed by PsychonautWiki or PsychonautWiki Journal.

## Contributing

Please read [CONTRIBUTING.md](CONTRIBUTING.md) and the [Code of Conduct](CODE_OF_CONDUCT.md).
