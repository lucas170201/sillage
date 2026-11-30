#!/usr/bin/env bash
# Create the GitHub remote and push a clean main branch.
# Requires: gh auth login (scopes: repo)
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

REPO_NAME="${REPO_NAME:-sillage}"
VISIBILITY="${VISIBILITY:-public}" # public | private
DEFAULT_BRANCH="main"

if ! command -v gh >/dev/null 2>&1; then
  echo "Install GitHub CLI: https://cli.github.com/" >&2
  exit 1
fi

if ! gh auth status >/dev/null 2>&1; then
  echo "Not logged in. Run: gh auth login" >&2
  exit 1
fi

echo "==> Preflight checks"
test -f LICENSE
test -f SECURITY.md
test -f NOTICE
git rev-parse --is-inside-work-tree >/dev/null

if git ls-files | grep -E '(\.env$|key\.properties|\.jks$|\.keystore$|google-services\.json|GoogleService-Info\.plist|local\.properties)$' >/dev/null; then
  echo "Refusing to push: sensitive path is tracked by git." >&2
  git ls-files | grep -E '(\.env$|key\.properties|\.jks$|\.keystore$|google-services\.json|GoogleService-Info\.plist|local\.properties)$' >&2
  exit 1
fi

echo "==> Ensure branch $DEFAULT_BRANCH"
current="$(git branch --show-current)"
if [[ "$current" != "$DEFAULT_BRANCH" ]]; then
  git branch -f "$DEFAULT_BRANCH" HEAD
  git checkout "$DEFAULT_BRANCH"
fi

if git remote get-url origin >/dev/null 2>&1; then
  echo "Remote 'origin' already exists: $(git remote get-url origin)" >&2
  echo "Aborting to avoid overwriting an existing remote." >&2
  exit 1
fi

echo "==> Create GitHub repo ($VISIBILITY) named $REPO_NAME"
gh repo create "$REPO_NAME" \
  --"$VISIBILITY" \
  --source=. \
  --remote=origin \
  --description "Local-first harm-reduction substance journal for Android & iOS" \
  --push

echo "==> Recommended repo settings"
gh repo edit --enable-issues --enable-wiki=false --delete-branch-on-merge || true

cat <<EOF

Done.

Next (GitHub UI → Settings → Branches):
  1. Protect 'main': require PR, require status checks (CI / Analyze & test, Secret scan)
  2. Disable force-pushes on main
  3. Confirm Actions are allowed for Gitleaks + Flutter CI

Repo: $(gh repo view --json url -q .url)
EOF
