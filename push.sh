#!/usr/bin/env bash
# Initialise, commit and push this bundle to bugfixbob/alternate-undefined_skill_call-lineage.
# Retargeted 2026-12-17: it used to push to bugfixbob/undefined_skill_call.
# Requires: git, and either gh (authenticated) or a credential helper.
set -euo pipefail

REPO="bugfixbob/alternate-undefined_skill_call-lineage"
BRANCH="main"

if [ ! -d .git ]; then
  git init -b "$BRANCH"
fi

git add -A
if git diff --cached --quiet; then
  echo "nothing to commit"
else
  git commit -m "skill manifest lineage, reconciliation records and figures"
fi

if ! git remote get-url origin >/dev/null 2>&1; then
  git remote add origin "https://github.com/${REPO}.git"
fi

# create the repo if it does not exist yet
if command -v gh >/dev/null 2>&1; then
  gh repo view "$REPO" >/dev/null 2>&1 || gh repo create "$REPO" --private --source=. --remote=origin
fi

git push -u origin "$BRANCH"
echo "pushed to https://github.com/${REPO}"
