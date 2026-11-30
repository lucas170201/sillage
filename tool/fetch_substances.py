#!/usr/bin/env python3
"""Fetch PsychonautWiki semantic substance data via Bifrost GraphQL.

Outputs assets/substances/catalogue.json for offline use in Sillage.

Licence of fetched semantic data: CC BY 4.0 (PsychonautWiki).
See NOTICE. Does not fetch personal reports or wiki images.
"""

from __future__ import annotations

import argparse
import json
import re
import sys
import time
import urllib.error
import urllib.request
from datetime import datetime, timezone
from pathlib import Path

API_URL = "https://api.psychonautwiki.org/"
PAGE_SIZE = 50

QUERY = """
query ($limit: Int!, $offset: Int!) {
  substances(query: "", limit: $limit, offset: $offset) {
    name
    url
    featured
    summary
    commonNames
    systematicName
    addictionPotential
    toxicity
    crossTolerances
    class {
      chemical
      psychoactive
    }
    tolerance {
      full
      half
      zero
    }
    uncertainInteractions { name }
    unsafeInteractions { name }
    dangerousInteractions { name }
    effects { name }
    roas {
      name
      dose {
        units
        threshold
        heavy
        light { min max }
        common { min max }
        strong { min max }
      }
      duration {
        onset { min max units }
        comeup { min max units }
        peak { min max units }
        offset { min max units }
        total { min max units }
        afterglow { min max units }
      }
      bioavailability { min max }
    }
  }
}
"""


def slugify(name: str) -> str:
    s = name.strip().lower()
    s = s.replace("µ", "u").replace("μ", "u")
    s = re.sub(r"[^a-z0-9]+", "-", s)
    return s.strip("-") or "unknown"


def gql(query: str, variables: dict, retries: int = 4) -> dict:
    body = json.dumps({"query": query, "variables": variables}).encode("utf-8")
    delay = 1.0
    last_err: Exception | None = None
    for _ in range(retries):
        try:
            req = urllib.request.Request(
                API_URL,
                data=body,
                headers={
                    "Content-Type": "application/json",
                    "Accept": "application/json",
                    "User-Agent": "SillageCatalogueFetcher/0.1 (+https://github.com/lucas170201/sillage)",
                },
                method="POST",
            )
            with urllib.request.urlopen(req, timeout=90) as resp:
                payload = json.load(resp)
            if payload.get("errors"):
                raise RuntimeError(payload["errors"])
            return payload["data"]
        except (urllib.error.URLError, TimeoutError, RuntimeError) as err:
            last_err = err
            time.sleep(delay)
            delay *= 2
    raise RuntimeError(f"GraphQL request failed after retries: {last_err}")


def clean_range(obj: dict | None) -> dict | None:
    if not obj:
        return None
    out = {}
    for key in ("min", "max", "units"):
        if key in obj and obj[key] is not None:
            out[key] = obj[key]
    return out or None


def clean_dose(dose: dict | None) -> dict | None:
    if not dose:
        return None
    out: dict = {}
    if dose.get("units"):
        out["units"] = dose["units"]
    for key in ("threshold", "heavy"):
        if dose.get(key) is not None:
            out[key] = dose[key]
    for key in ("light", "common", "strong"):
        cleaned = clean_range(dose.get(key))
        if cleaned:
            out[key] = cleaned
    return out or None


def clean_duration(duration: dict | None) -> dict | None:
    if not duration:
        return None
    out: dict = {}
    for key in ("onset", "comeup", "peak", "offset", "total", "afterglow"):
        cleaned = clean_range(duration.get(key))
        if cleaned:
            out[key] = cleaned
    return out or None


def normalize_substance(raw: dict) -> dict:
    name = raw["name"]
    classes = []
    klass = raw.get("class") or {}
    for bucket in ("psychoactive", "chemical"):
        for item in klass.get(bucket) or []:
            if item and item not in classes:
                classes.append(item)

    def interaction_names(key: str) -> list[str]:
        return [i["name"] for i in (raw.get(key) or []) if i and i.get("name")]

    roas = []
    for roa in raw.get("roas") or []:
        entry = {"name": roa.get("name") or "unknown"}
        dose = clean_dose(roa.get("dose"))
        duration = clean_duration(roa.get("duration"))
        bio = clean_range(roa.get("bioavailability"))
        if dose:
            entry["dose"] = dose
        if duration:
            entry["duration"] = duration
        if bio:
            entry["bioavailability"] = bio
        roas.append(entry)

    tolerance = raw.get("tolerance") or {}
    out = {
        "id": slugify(name),
        "name": name,
        "commonNames": [n for n in (raw.get("commonNames") or []) if n],
        "classes": classes,
        "psychoactiveClasses": list(klass.get("psychoactive") or []),
        "chemicalClasses": list(klass.get("chemical") or []),
        "summary": (raw.get("summary") or "").strip() or None,
        "url": raw.get("url"),
        "featured": bool(raw.get("featured")),
        "systematicName": raw.get("systematicName"),
        "addictionPotential": raw.get("addictionPotential"),
        "toxicity": [t for t in (raw.get("toxicity") or []) if t],
        "crossTolerances": [t for t in (raw.get("crossTolerances") or []) if t],
        "tolerance": {
            k: tolerance.get(k)
            for k in ("full", "half", "zero")
            if tolerance.get(k)
        }
        or None,
        "interactions": {
            "uncertain": interaction_names("uncertainInteractions"),
            "unsafe": interaction_names("unsafeInteractions"),
            "dangerous": interaction_names("dangerousInteractions"),
        },
        "effects": [e["name"] for e in (raw.get("effects") or []) if e.get("name")],
        "roas": roas,
    }
    # Drop empty containers
    if not out["tolerance"]:
        out.pop("tolerance")
    if not any(out["interactions"].values()):
        out["interactions"] = {"uncertain": [], "unsafe": [], "dangerous": []}
    return out


def fetch_all() -> list[dict]:
    substances: list[dict] = []
    offset = 0
    while True:
        data = gql(QUERY, {"limit": PAGE_SIZE, "offset": offset})
        batch = data["substances"]
        if not batch:
            break
        substances.extend(normalize_substance(s) for s in batch)
        print(f"fetched offset={offset} batch={len(batch)} total={len(substances)}", file=sys.stderr)
        if len(batch) < PAGE_SIZE:
            break
        offset += PAGE_SIZE
        time.sleep(0.2)  # be polite
    # Stable sort
    substances.sort(key=lambda s: s["name"].lower())
    return substances


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    root = Path(__file__).resolve().parents[1]
    parser.add_argument(
        "--out",
        type=Path,
        default=root / "assets" / "substances" / "catalogue.json",
    )
    args = parser.parse_args()

    substances = fetch_all()
    catalogue = {
        "version": datetime.now(timezone.utc).strftime("%Y.%m.%d"),
        "fetchedAt": datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ"),
        "source": "PsychonautWiki",
        "sourceApi": API_URL,
        "license": "CC BY 4.0",
        "attribution": (
            "Substance semantic data © PsychonautWiki contributors, "
            "licensed under CC BY 4.0. See NOTICE and https://psychonautwiki.org/wiki/Copyrights"
        ),
        "substanceCount": len(substances),
        "substances": substances,
    }

    args.out.parent.mkdir(parents=True, exist_ok=True)
    args.out.write_text(
        json.dumps(catalogue, ensure_ascii=False, indent=2) + "\n",
        encoding="utf-8",
    )
    print(f"Wrote {len(substances)} substances → {args.out}", file=sys.stderr)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
