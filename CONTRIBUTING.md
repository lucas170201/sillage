# Contributing to Sillage

Thanks for helping. Sillage is harm-reduction software: keep the bar high on privacy, accuracy, and clarity.

## Rules of the road

1. **Journal stays local** — no network code under `lib/data/journal/`.
2. **No paywall on core HR** — logging, catalogue, interactions, and JSON backup stay free.
3. **PsychonautWiki data** — semantic data only, CC BY 4.0 attribution in `NOTICE` and in-app credits. No personal reports, no unchecked images.
4. **No secrets in git** — keystores, tokens, `.env`, Google/Firebase configs stay out.
5. **Languages** — UI strings via ARB (`lib/l10n`). MVP locales: `en`, `fr`.

## Setup

```bash
flutter pub get
dart run build_runner build
flutter analyze
flutter test
```

## Pull requests

- One concern per PR
- `flutter analyze` clean
- Tests for privacy / backup / data parsing when you touch those paths
- Update `NOTICE` if you add third-party data
- Never commit generated crash logs, keystores, or real journal exports

## Commit style

Prefer clear, imperative subjects:

```text
Add JSON import validation for schemaVersion 1
```

## Code of conduct

Be respectful. No harassment, no encouraging unsafe use, no dumping illegal sourcing advice into issues or PRs. Harm reduction ≠ facilitation.
