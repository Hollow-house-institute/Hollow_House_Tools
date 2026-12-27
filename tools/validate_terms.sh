#!/usr/bin/env bash

set -euo pipefail

grep -R "Decision Boundary\|Authority\|Governance" . >/dev/null || {
  echo "FAIL: Missing canonical structure"
  exit 1
}
