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

# create the repo only if GitHub says it does not exist (HTTP 404)
if command -v gh >/dev/null 2>&1; then
  # Any other failure (not signed in, no network, no access) skips the create
  # and goes on to the push. `gh repo view || gh repo create` treated every
  # failure as "missing", tried to create a repo that exists, and stopped
  # before the push under set -e.
  # origin is already set above, so create the remote repo only; --source/--remote
  # would try to add origin a second time and fail before the push.
  if ! check_out=$(gh api "repos/${REPO}" --silent 2>&1); then
    if printf '%s' "$check_out" | grep -q 'HTTP 404'; then
      gh repo create "$REPO" --private
    else
      echo "could not check ${REPO}, skipping create: ${check_out}" >&2
    fi
  fi
fi

git push -u origin "$BRANCH"
echo "pushed to https://github.com/${REPO}"
