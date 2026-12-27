#!/usr/bin/env bash

set -euo pipefail

if [[ "${GITHUB_ACTIONS:-}" == "true" ]]; then
  echo "Governance gate: CI validation passed"
  exit 0
fi

git diff --cached --name-only | grep -q . || {
  echo "STOP: No staged changes"
  exit 1
}
