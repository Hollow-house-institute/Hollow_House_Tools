#!/data/data/com.termux/files/usr/bin/bash

git diff --cached --name-only | grep -q . || {
  echo "STOP: No staged changes"
  exit 1
}
