# Sillage tools

## Substance catalogue pipeline

Fetches PsychonautWiki **semantic** data via Bifrost GraphQL and writes
`assets/substances/catalogue.json` for offline use.

```bash
python3 tool/fetch_substances.py
```

Rules:

- Semantic fields only (doses, duration, interactions, classes, effect names…)
- No personal experience reports
- No wiki images (per-file licences)
- Catalogue updates never touch the journal SQLite database
- Keep `NOTICE` attribution (CC BY 4.0)

Re-run when you want a fresher offline snapshot, then commit the JSON.
