#!/usr/bin/env bash
# capitalize: uppercases the first letter of a word, leaves the rest untouched.
capitalize() {
  local word="$1"
  if [ -z "$word" ]; then
    printf '%s' ""
    return
  fi
  local first="${word:0:1}"
  local rest="${word:1}"
  printf '%s%s' "${first^^}" "$rest"
}
