#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/lib.sh"

assert_eq() {
  local desc="$1" expected="$2" actual="$3"
  if [ "$expected" != "$actual" ]; then
    echo "FAIL: $desc (expected '$expected', got '$actual')"
    exit 1
  fi
  echo "PASS: $desc"
}

assert_eq "capitalizes a lowercase word" "Hello" "$(capitalize hello)"
assert_eq "leaves an already-capitalized word unchanged" "World" "$(capitalize World)"
assert_eq "handles an empty string" "" "$(capitalize "")"
assert_eq "handles a single-character word" "A" "$(capitalize a)"

echo "All tests passed."
