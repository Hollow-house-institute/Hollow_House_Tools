#!/data/data/com.termux/files/usr/bin/bash

grep -R "Decision Boundary\|Authority\|Governance" . >/dev/null || {
  echo "FAIL: Missing canonical structure"
  exit 1
}
