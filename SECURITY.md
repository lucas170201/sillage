# Security Policy

## Privacy invariant

Sillage is **local-first**. Journal data (experiences, ingestions, notes) must:

- stay in on-device SQLite only
- never be uploaded by the app
- never be sent to analytics, crash, or ad SDKs
- leave the device only via an **explicit user-triggered** JSON export

If you find a path that sends journal content off-device without deliberate user export, treat it as a **critical** vulnerability.

## Supported versions

| Version | Supported |
| ------- | --------- |
| `main` (unreleased 0.x) | Yes |
| Pre-release / sideload builds | Best effort |

## Reporting a vulnerability

Please **do not** open a public GitHub issue for security problems.

Email the maintainer privately (see the GitHub profile / repo owner email) with:

1. Description of the issue
2. Steps to reproduce
3. Impact (especially anything touching journal data or backups)
4. Affected platform (Android / iOS) and app version if known

We aim to acknowledge reports within a few days and to ship a fix before any public disclosure.

## Scope

In scope:

- Leakage of journal data (network, logs, backups, share intents)
- Insecure handling of export/import files
- Dependency issues that could compromise on-device data
- Supply-chain / CI secrets exposure in this repository

Out of scope:

- Jailbroken / rooted device attackers with full filesystem access (still welcome as hardening tips)
- Social engineering of users after they voluntarily share an export file
- Store policy / guideline disputes

## Secrets in this repository

This project must never contain:

- API keys, tokens, or `.env` files with secrets
- Android keystores / `key.properties`
- Apple AuthKey / provisioning profiles
- Firebase / Google services plist or JSON
- Real user journal backups

CI should fail closed if secrets are detected.
