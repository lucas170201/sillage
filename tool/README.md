# Sillage tools

## Substance catalogue pipeline (next milestone)

Fetch PsychonautWiki **semantic** data via Bifrost GraphQL
(`https://api.psychonautwiki.org`), normalize into
`assets/substances/catalogue.json`, and keep `NOTICE` attribution (CC BY 4.0).

Rules:

- Semantic fields only (doses, duration, interactions, classes…)
- No personal experience reports
- No wiki images unless licence-checked per file
- Catalogue updates never touch the journal SQLite database
